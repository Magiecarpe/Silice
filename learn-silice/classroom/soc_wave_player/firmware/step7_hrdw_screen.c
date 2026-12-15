// @sylefeb 2022-01-10
// MIT license, see LICENSE_MIT in Silice repo root
// https://github.com/sylefeb/Silice/

#include "config.h"
#include "std.h"
#include "oled.h"
#include "display.h"
#include "printf.h"
#include "sdcard.h"
#include "fat_io_lib/src/fat_filelib.h"

#ifndef HWFBUFFER
#error This firmware needs HWFBUFFER defined
#endif

#ifdef SIM_FAST
#define SIM_PAUSE(n) pause((n) / 25)
#else
#define SIM_PAUSE(n) pause(n)
#endif

#define BTN_FIRE1 (1 << 1)
#define BTN_FIRE2 (1 << 2)
#define BTN_UP    (1 << 3)
#define BTN_DOWN  (1 << 4)
#define BTN_LEFT  (1 << 5)
#define BTN_RIGHT (1 << 6)

#define N_ITEMS 4
const char *menu_items[N_ITEMS] = {
  "Lecteur Audio (SD)",
  "DVD Bounce (normal)",
  "DVD Bounce (rapide)",
  "Test son coin",
};

#define MAX_FILES    12
#define MAX_NAME_LEN 32

static char          sd_files[MAX_FILES][MAX_NAME_LEN];
static unsigned int  sd_sizes[MAX_FILES];
static int           sd_n_files = 0;
static int           sd_mounted = 0;
static unsigned char io_buf[512];

void fb_clear(unsigned char color)
{
  volatile unsigned char *fb = display_framebuffer();
  for (int i = 0; i < 128 * 128; ++i) {
    fb[i] = color;
  }
}

void clear_audio()
{
  volatile unsigned char *addr = (volatile unsigned char *)(*AUDIO);
  while (addr == (volatile unsigned char *)(*AUDIO)) { }
  for (int b = 0; b < 2; ++b) {
    addr = (volatile unsigned char *)(*AUDIO);
    for (int i = 0; i < 512; ++i) {
      addr[i] = 0;
    }
    while (addr == (volatile unsigned char *)(*AUDIO)) { }
  }
}

// Verifie si 'str' se termine par ".raw" (insensible a la casse)
static int is_raw_audio(const char *str)
{
  size_t len = strlen(str);
  if (len <= 4) {
    return 0;
  }
  const char *ext = str + (len - 4);
  if (ext[0] != '.') return 0;
  char c1 = (ext[1] >= 'A' && ext[1] <= 'Z') ? (char)(ext[1] - 'A' + 'a') : ext[1];
  char c2 = (ext[2] >= 'A' && ext[2] <= 'Z') ? (char)(ext[2] - 'A' + 'a') : ext[2];
  char c3 = (ext[3] >= 'A' && ext[3] <= 'Z') ? (char)(ext[3] - 'A' + 'a') : ext[3];
  if (c1 != 'r' || c2 != 'a' || c3 != 'w') return 0;

  // Ignorer l'image exemple "img.raw" de la step 2
  if (len == 7 &&
      (str[0] == 'i' || str[0] == 'I') &&
      (str[1] == 'm' || str[1] == 'M') &&
      (str[2] == 'g' || str[2] == 'G')) {
    return 0;
  }
  return 1;
}

// Monte la carte SD une seule fois et liste les fichiers .raw
static int sd_mount_and_scan()
{
#ifdef SIM_FAST
  fb_clear(0);
  display_set_cursor(0, 0);
  display_set_front_back_color(0, 255);
  printf("    ===== AUDIO =====    \n\n");
  display_set_front_back_color(255, 0);
  printf("Simulation Verilator :\n");
  printf("pas de carte SD.\n\n");
  printf("FIRE2 : retour menu\n");
  while (!(*BUTTONS & BTN_FIRE2)) {
    SIM_PAUSE(500000);
  }
  SIM_PAUSE(4000000);
  return 0;
#else
  if (!sd_mounted) {
    fb_clear(0);
    display_set_cursor(0, 0);
    display_set_front_back_color(0, 255);
    printf("    ===== AUDIO =====    \n\n");
    display_set_front_back_color(255, 0);
    printf("Init carte SD...\n");

    sdcard_init();
    fl_init();
    int iter = 0;
    while (fl_attach_media(sdcard_readsector, sdcard_writesector) != FAT_INIT_OK) {
      *LEDS = ++iter;
      if (*BUTTONS & BTN_FIRE2) {
        *LEDS = 0;
        return 0;
      }
    }
    *LEDS = 0;
    sd_mounted = 1;
  }

  // Lister tous les fichiers .raw a la racine "/"
  sd_n_files = 0;
  FL_DIR dirstat;
  if (fl_opendir("/", &dirstat)) {
    struct fs_dir_ent dirent;
    while (fl_readdir(&dirstat, &dirent) == 0 && sd_n_files < MAX_FILES) {
      if (!dirent.is_dir && dirent.filename[0] != '.' && is_raw_audio(dirent.filename)) {
        strncpy(sd_files[sd_n_files], dirent.filename, MAX_NAME_LEN - 1);
        sd_files[sd_n_files][MAX_NAME_LEN - 1] = '\0';
        sd_sizes[sd_n_files] = dirent.size;
        ++sd_n_files;
      }
    }
    fl_closedir(&dirstat);
  }
  return 1;
#endif
}

// Charge une pochette 128x128 niveaux de gris "/<song>.img" si presente
static int load_song_image(const char *filename)
{
  char img_path[MAX_NAME_LEN + 8];
  img_path[0] = '/';
  img_path[1] = '\0';
  strncpy(img_path + 1, filename, MAX_NAME_LEN - 1);
  img_path[MAX_NAME_LEN] = '\0';
  strcat(img_path, ".img");

  FL_FILE *img = fl_fopen(img_path, "rb");
  if (img == NULL) {
    return 0;
  }

  volatile unsigned char *fb = display_framebuffer();
  int offset = 0;
  while (offset < 128 * 128) {
    int n = fl_fread(io_buf, 1, 512, img);
    if (n <= 0) break;
    for (int i = 0; i < n && (offset + i) < 128 * 128; ++i) {
      fb[offset + i] = io_buf[i];
    }
    offset += n;
  }
  fl_fclose(img);
  return 1;
}

// Lit un morceau .raw en streaming materiel (*AUDIO) avec Pause (FIRE1) et Stop (FIRE2)
static void play_song(int idx)
{
  char path[MAX_NAME_LEN + 2];
  path[0] = '/';
  strncpy(path + 1, sd_files[idx], MAX_NAME_LEN);
  path[MAX_NAME_LEN + 1] = '\0';

  FL_FILE *f = fl_fopen(path, "rb");
  if (f == NULL) {
    fb_clear(0);
    display_set_cursor(0, 40);
    display_set_front_back_color(255, 0);
    printf("Erreur ouverture:\n%s\n", sd_files[idx]);
    SIM_PAUSE(25000000);
    return;
  }

  // Afficher la pochette <nom>.raw.img si elle existe, sinon ecran texte
  int has_img = load_song_image(sd_files[idx]);
  if (!has_img) {
    fb_clear(0);
    display_set_cursor(0, 0);
    display_set_front_back_color(0, 255);
    printf("    === LECTURE ===      \n\n");
    display_set_front_back_color(255, 0);
    printf("Piste:\n%s\n\n", sd_files[idx]);
  }

  // Bandeau de controles en bas
  display_set_cursor(0, 104);
  display_set_front_back_color(0, 255);
  printf(" > EN COURS             ");
  display_set_cursor(0, 116);
  display_set_front_back_color(200, 0);
  printf("F1:Pause   F2:Stop      ");

  int paused = 0;
  unsigned int played = 0;
  int tot_s = (int)(sd_sizes[idx] / 8000U);
  int ui_div = 0;

  // Synchro sur un debut de buffer audio
  volatile unsigned char *hw_addr = (volatile unsigned char *)(*AUDIO);
  while (hw_addr == (volatile unsigned char *)(*AUDIO)) { }

  while (1) {
    if (paused) {
      if (*BUTTONS & BTN_FIRE2) {
        break;
      }
      if (*BUTTONS & BTN_FIRE1) {
        paused = 0;
        display_set_cursor(0, 104);
        display_set_front_back_color(0, 255);
        printf(" > EN COURS             ");
        while (*BUTTONS & BTN_FIRE1) { }
        hw_addr = (volatile unsigned char *)(*AUDIO);
        while (hw_addr == (volatile unsigned char *)(*AUDIO)) { }
      }
      continue;
    }

    // Lecture de 512 octets (= 64 ms a 8 kHz)
    int sz = fl_fread(io_buf, 1, 512, f);
    if (sz <= 0) {
      break; // fin du fichier
    }
    played += (unsigned int)sz;

    // Ecriture octet par octet dans le buffer audio materiel + calcul VU-metre LEDs
    hw_addr = (volatile unsigned char *)(*AUDIO);
    int peak = 0;
    for (int i = 0; i < 512; ++i) {
      unsigned char s = (i < sz) ? io_buf[i] : 0;
      hw_addr[i] = s;
      int c = (int)s - 128;
      if (c < 0) c = -c;
      if (c > peak) peak = c;
    }
    int nleds = (peak + 8) >> 4;
    if (nleds > 8) nleds = 8;
    *LEDS = (nleds == 0) ? 0 : ((1 << nleds) - 1);

    // Mise a jour du temps ecoule toutes les ~256 ms
    if ((++ui_div & 3) == 0) {
      int cur_s = (int)(played / 8000U);
      display_set_cursor(80, 104);
      display_set_front_back_color(0, 255);
      printf("%d:%d%d/%d:%d%d",
             cur_s / 60, (cur_s % 60) / 10, cur_s % 10,
             tot_s / 60, (tot_s % 60) / 10, tot_s % 10);
    }

    // Attente du swap materiel tout en scrutant FIRE1 (pause) et FIRE2 (stop)
    int stop = 0;
    while (hw_addr == (volatile unsigned char *)(*AUDIO)) {
      if (*BUTTONS & BTN_FIRE2) {
        stop = 1;
        break;
      }
      if (*BUTTONS & BTN_FIRE1) {
        paused = 1;
        clear_audio();
        *LEDS = 0;
        display_set_cursor(0, 104);
        display_set_front_back_color(0, 255);
        printf(" || PAUSE               ");
        while (*BUTTONS & BTN_FIRE1) { }
        break;
      }
    }

    if (stop || sz < 512) {
      break;
    }
  }

  clear_audio();
  *LEDS = 0;
  fl_fclose(f);
  while (*BUTTONS & BTN_FIRE2) { }
  SIM_PAUSE(3000000);
}

// Sous-menu de selection des fichiers audio sur la carte SD
void run_audio_player()
{
  if (!sd_mount_and_scan()) {
    return;
  }

  if (sd_n_files == 0) {
    fb_clear(0);
    display_set_cursor(0, 0);
    display_set_front_back_color(0, 255);
    printf("    ===== AUDIO =====    \n\n");
    display_set_front_back_color(255, 0);
    printf("Aucun fichier .raw\ntrouve sur la SD.\n\n");
    printf("FIRE2 : retour menu\n");
    while (!(*BUTTONS & BTN_FIRE2)) { }
    SIM_PAUSE(4000000);
    return;
  }

  int selected = 0;
  int pulse = 0;
  fb_clear(0);

  while (1) {
    display_set_cursor(0, 0);
    display_set_front_back_color((pulse + 127) & 255, pulse);
    pulse += 7;
    printf("    ===== AUDIO =====    \n\n");

    for (int i = 0; i < sd_n_files; ++i) {
      if (i == selected) {
        display_set_front_back_color(0, 255);
      } else {
        display_set_front_back_color(255, 0);
      }
      printf("%d> %s\n", i, sd_files[i]);
    }

    display_set_cursor(0, 112);
    display_set_front_back_color(180, 0);
    printf("F1:Lire   F2:Menu       ");

    SIM_PAUSE(1500000);

    int b = *BUTTONS;
    if (b & BTN_DOWN) {
      selected = (selected + 1) % sd_n_files;
      *SNDGEN = 1;
      SIM_PAUSE(3000000);
    } else if (b & BTN_UP) {
      selected = (selected - 1 + sd_n_files) % sd_n_files;
      *SNDGEN = 3;
      SIM_PAUSE(3000000);
    } else if (b & BTN_FIRE1) {
      SIM_PAUSE(3000000);
      play_song(selected);
      fb_clear(0);
    } else if (b & BTN_FIRE2) {
      *SNDGEN = 1;
      SIM_PAUSE(4000000);
      return;
    }
  }
}

int run_menu()
{
  fb_clear(0);
  *LEDS = 0;

  int selected = 0;
  int pulse = 0;

  while (1) {
    display_set_cursor(0, 0);
    display_set_front_back_color((pulse + 127) & 255, pulse);
    pulse += 7;
    printf("     ===== MENU =====    \n\n");

    for (int i = 0; i < N_ITEMS; ++i) {
      if (i == selected) {
        display_set_front_back_color(0, 255);
      } else {
        display_set_front_back_color(255, 0);
      }
      printf("%d> %s\n", i, menu_items[i]);
    }

    display_set_cursor(0, 104);
    display_set_front_back_color(180, 0);
    printf("UP/DOWN : choisir\n");
    printf("FIRE1   : lancer\n");
    printf("FIRE2   : quitter\n");

    // rythme du clignotement (~60 ms)
    SIM_PAUSE(1500000);

    int b = *BUTTONS;
    if (b & BTN_DOWN) {
      selected = (selected + 1) % N_ITEMS;
      *SNDGEN = 1;
      SIM_PAUSE(3000000);
    } else if (b & BTN_UP) {
      selected = (selected - 1 + N_ITEMS) % N_ITEMS;
      *SNDGEN = 3;
      SIM_PAUSE(3000000);
    } else if (b & BTN_FIRE1) {
      *SNDGEN = 2;
      SIM_PAUSE(4000000);
      return selected;
    }
  }
}

void run_dvd_game(int speed_pause)
{
  volatile unsigned char *fb = display_framebuffer();
  display_set_front_back_color(255, 0);

  // gradient background
  for (int i = 0; i < 128; ++i) {
    for (int j = 0; j < 128; ++j) {
      fb[i + (j << 7)] = i;
    }
  }

  // bouncing text
  int dx = 2;
  int dy = 2;
  int x  = 0;
  int y  = 8;
  int corners = 0;
  *LEDS = 0;

  while (1) {
    display_set_cursor(0, 0);
    printf("Coins atteints : %d", corners);
    display_set_cursor(x, y);
    printf("Hello world!");

    SIM_PAUSE(speed_pause);

    // retour au menu sur FIRE2
    if (*BUTTONS & BTN_FIRE2) {
      *SNDGEN = 1;
      SIM_PAUSE(4000000);
      break;
    }

    // effacer l'ancien texte en restaurant le degrade
    for (int i = y; i < y + 8; ++i) {
      for (int j = x; j < x + 60; ++j) {
        fb[i + (j << 7)] = i;
      }
    }

    int hit_x = 0;
    int hit_y = 0;

    x += dx;
    if (x >= 68) {
      x = 68;
      dx = -dx;
      hit_x = 1;
    } else if (x <= 0) {
      x = 0;
      dx = -dx;
      hit_x = 1;
    }

    y += dy;
    if (y >= 120) {
      y = 120;
      dy = -dy;
      hit_y = 1;
    } else if (y <= 8) {
      y = 8;
      dy = -dy;
      hit_y = 1;
    }

    if (hit_x && hit_y) {
      corners += 1;
      *LEDS = corners;
      *SNDGEN = 2;
    } else if (hit_x) {
      *SNDGEN = 1;
    } else if (hit_y) {
      *SNDGEN = 3;
    }
  }
}

void main()
{
  // install putchar handler for printf
  f_putchar = display_putchar;
  // init display
  oled_init();
  oled_fullscreen();
  oled_clear(0);
  clear_audio();

  while (1) {
    int choice = run_menu();
    if (choice == 0) {
      run_audio_player();
    } else if (choice == 1) {
      run_dvd_game(500000);
    } else if (choice == 2) {
      run_dvd_game(200000);
    } else if (choice == 3) {
      *SNDGEN = 2;
      SIM_PAUSE(8000000);
    }
  }
}
