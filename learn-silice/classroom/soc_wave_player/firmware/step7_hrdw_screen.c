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

// Modes de unit lightshow (pilote via *LIGHTSHOW @ 0x10400)
//   0      : pilotage direct via *LEDS
//   1..254 : luminosite PWM materielle des 8 LEDs (effet respiration dans le menu)
//   255    : luminosite PWM synchronisee en hardware sur l'amplitude audio !
#define LIGHTSHOW_OFF        0
#define LIGHTSHOW_AUDIO_SYNC 255

#define N_ITEMS 4
const char *menu_items[N_ITEMS] = {
  "Lecteur Audio (SD)",
  "DVD Bounce (normal)",
  "DVD Bounce (rapide)",
  "Test son coin",
};

#define MAX_ALBUMS   12
#define MAX_TRACKS   12
#define MAX_NAME_LEN 32
#define MAX_PATH_LEN 72

static char          sd_albums[MAX_ALBUMS][MAX_NAME_LEN]; // nom d'affichage
static char          sd_album_paths[MAX_ALBUMS][MAX_NAME_LEN + 2]; // "/Album" ou "/"
static int           sd_n_albums = 0;

static char          sd_tracks[MAX_TRACKS][MAX_NAME_LEN];
static unsigned int  sd_track_sizes[MAX_TRACKS];
static int           sd_n_tracks = 0;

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

// Construit "<dir>/<name>" proprement (gere dir == "/")
static void join_path(const char *dir, const char *name, char *out, int out_sz)
{
  int pos = 0;
  if (dir[0] == '/' && dir[1] == '\0') {
    out[pos++] = '/';
  } else {
    while (*dir && pos < out_sz - 2) {
      out[pos++] = *dir++;
    }
    if (pos == 0 || out[pos - 1] != '/') {
      out[pos++] = '/';
    }
  }
  while (*name && pos < out_sz - 1) {
    out[pos++] = *name++;
  }
  out[pos] = '\0';
}

// Verifie si 'str' se termine par ".raw" (insensible a la casse, exclut "img.raw")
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

  if (len == 7 &&
      (str[0] == 'i' || str[0] == 'I') &&
      (str[1] == 'm' || str[1] == 'M') &&
      (str[2] == 'g' || str[2] == 'G')) {
    return 0;
  }
  return 1;
}

// Monte la carte SD une fois et liste les albums (1 repertoire = 1 album + racine si .raw)
static int sd_mount_and_scan_albums()
{
#ifdef SIM_FAST
  fb_clear(0);
  display_set_cursor(0, 0);
  display_set_front_back_color(0, 255);
  printf("    ==== ALBUMS ====     \n\n");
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
    printf("    ==== ALBUMS ====     \n\n");
    display_set_front_back_color(255, 0);
    printf("Init carte SD...\n");

    sdcard_init();
    fl_init();
    while (fl_attach_media(sdcard_readsector, sdcard_writesector) != FAT_INIT_OK) {
      if (*BUTTONS & BTN_FIRE2) {
        return 0;
      }
    }
    sd_mounted = 1;
  }

  sd_n_albums = 0;
  int has_root_raw = 0;

  FL_DIR dirstat;
  if (fl_opendir("/", &dirstat)) {
    struct fs_dir_ent dirent;
    while (fl_readdir(&dirstat, &dirent) == 0) {
      if (dirent.filename[0] == '.') continue;
      if (dirent.is_dir) {
        // Ignorer le dossier systeme Windows FAT32
        if (strncmp(dirent.filename, "System Volume", 13) == 0) continue;
        if (strncmp(dirent.filename, "SYSTEM~", 7) == 0) continue;
        if (sd_n_albums < MAX_ALBUMS - 1) {
          strncpy(sd_albums[sd_n_albums], dirent.filename, MAX_NAME_LEN - 1);
          sd_albums[sd_n_albums][MAX_NAME_LEN - 1] = '\0';
          join_path("/", sd_albums[sd_n_albums],
                    sd_album_paths[sd_n_albums], MAX_NAME_LEN + 2);
          ++sd_n_albums;
        }
      } else if (is_raw_audio(dirent.filename)) {
        has_root_raw = 1;
      }
    }
    fl_closedir(&dirstat);
  }

  // Si des .raw sont directement a la racine "/", proposer aussi un album "[Racine]"
  if (has_root_raw && sd_n_albums < MAX_ALBUMS) {
    strcpy(sd_albums[sd_n_albums], "[Racine /]");
    strcpy(sd_album_paths[sd_n_albums], "/");
    ++sd_n_albums;
  }
  return 1;
#endif
}

// Liste les fichiers .raw dans le repertoire de l'album choisi
static void sd_scan_tracks(const char *album_path)
{
  sd_n_tracks = 0;
  FL_DIR dirstat;
  if (fl_opendir(album_path, &dirstat)) {
    struct fs_dir_ent dirent;
    while (fl_readdir(&dirstat, &dirent) == 0 && sd_n_tracks < MAX_TRACKS) {
      if (!dirent.is_dir && dirent.filename[0] != '.' && is_raw_audio(dirent.filename)) {
        strncpy(sd_tracks[sd_n_tracks], dirent.filename, MAX_NAME_LEN - 1);
        sd_tracks[sd_n_tracks][MAX_NAME_LEN - 1] = '\0';
        sd_track_sizes[sd_n_tracks] = dirent.size;
        ++sd_n_tracks;
      }
    }
    fl_closedir(&dirstat);
  }
}

// Charge une image raw 128x128 niveaux de gris depuis 'img_path'
static int try_load_image(const char *img_path)
{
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

// Cherche la pochette dans l'ordre :
//   1) <album>/<piste>.img   (image specifique a la musique)
//   2) <album>/cover.img     (image de l'album)
//   3) <album>/img.raw       (image de l'album, nom alternatif)
//   4) /img.raw              (image par defaut a la racine)
static int load_album_or_song_image(const char *album_path, const char *song_name)
{
  char path[MAX_PATH_LEN];

  // 1) <album>/<song>.img
  char song_img[MAX_NAME_LEN + 6];
  strncpy(song_img, song_name, MAX_NAME_LEN - 1);
  song_img[MAX_NAME_LEN - 1] = '\0';
  strcat(song_img, ".img");
  join_path(album_path, song_img, path, MAX_PATH_LEN);
  if (try_load_image(path)) return 1;

  // 2) <album>/cover.img
  join_path(album_path, "cover.img", path, MAX_PATH_LEN);
  if (try_load_image(path)) return 1;

  // 3) <album>/img.raw
  join_path(album_path, "img.raw", path, MAX_PATH_LEN);
  if (try_load_image(path)) return 1;

  // 4) /img.raw
  if (try_load_image("/img.raw")) return 1;

  return 0;
}

// Lecture d'un morceau : Pause/Reprise (FIRE1), Arret (FIRE2), Lightshow HW synchro musique
static void play_song(const char *album_name, const char *album_path, int track_idx)
{
  char path[MAX_PATH_LEN];
  join_path(album_path, sd_tracks[track_idx], path, MAX_PATH_LEN);

  FL_FILE *f = fl_fopen(path, "rb");
  if (f == NULL) {
    fb_clear(0);
    display_set_cursor(0, 40);
    display_set_front_back_color(255, 0);
    printf("Erreur ouverture:\n%s\n", sd_tracks[track_idx]);
    SIM_PAUSE(25000000);
    return;
  }

  // Image de la musique ou de l'album (sinon affichage texte)
  if (!load_album_or_song_image(album_path, sd_tracks[track_idx])) {
    fb_clear(0);
    display_set_cursor(0, 0);
    display_set_front_back_color(0, 255);
    printf("    === LECTURE ===      \n\n");
    display_set_front_back_color(255, 0);
    printf("Album:\n%s\n\n", album_name);
    printf("Piste:\n%s\n", sd_tracks[track_idx]);
  }

  // Bandeau d'etat en bas
  display_set_cursor(0, 104);
  display_set_front_back_color(0, 255);
  printf(" > PLAY                 ");
  display_set_cursor(0, 116);
  display_set_front_back_color(200, 0);
  printf("F1:Pause   F2:Stop      ");

  // Activer la synchro audio PWM materielle dans unit lightshow !
  *LIGHTSHOW = LIGHTSHOW_AUDIO_SYNC;

  int paused = 0;
  unsigned int played = 0;
  int tot_s = (int)(sd_track_sizes[track_idx] / 8000U);
  int ui_div = 0;

  volatile unsigned char *hw_addr = (volatile unsigned char *)(*AUDIO);
  while (hw_addr == (volatile unsigned char *)(*AUDIO)) { }

  while (1) {
    if (paused) {
      if (*BUTTONS & BTN_FIRE2) {
        *SNDGEN = 1;
        break;
      }
      if (*BUTTONS & BTN_FIRE1) {
        paused = 0;
        *SNDGEN = 3;
        *LIGHTSHOW = LIGHTSHOW_AUDIO_SYNC;
        display_set_cursor(0, 104);
        display_set_front_back_color(0, 255);
        printf(" > PLAY                 ");
        while (*BUTTONS & BTN_FIRE1) { }
        hw_addr = (volatile unsigned char *)(*AUDIO);
        while (hw_addr == (volatile unsigned char *)(*AUDIO)) { }
      }
      continue;
    }

    int sz = fl_fread(io_buf, 1, 512, f);
    if (sz <= 0) {
      break;
    }
    played += (unsigned int)sz;

    // Ecriture octet par octet dans le buffer audio materiel
    // (unit lightshow lit audio_buffer.rdata0 directement en hardware !)
    hw_addr = (volatile unsigned char *)(*AUDIO);
    for (int i = 0; i < 512; ++i) {
      hw_addr[i] = (i < sz) ? io_buf[i] : 0;
    }

    if ((++ui_div & 3) == 0) {
      int cur_s = (int)(played / 8000U);
      display_set_cursor(75, 104);
      display_set_front_back_color(0, 255);
      printf("%d:%d%d/%d:%d%d",
             cur_s / 60, (cur_s % 60) / 10, cur_s % 10,
             tot_s / 60, (tot_s % 60) / 10, tot_s % 10);
    }

    int stop = 0;
    while (hw_addr == (volatile unsigned char *)(*AUDIO)) {
      if (*BUTTONS & BTN_FIRE2) {
        *SNDGEN = 1;
        stop = 1;
        break;
      }
      if (*BUTTONS & BTN_FIRE1) {
        paused = 1;
        clear_audio();
        *SNDGEN = 3;
        *LIGHTSHOW = 40; // faible luminosite PWM pendant la pause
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
  *LIGHTSHOW = LIGHTSHOW_OFF;
  fl_fclose(f);
  while (*BUTTONS & BTN_FIRE2) { }
  SIM_PAUSE(3000000);
}

// Sous-menu des morceaux d'un album
static void run_track_menu(int album_idx)
{
  sd_scan_tracks(sd_album_paths[album_idx]);

  if (sd_n_tracks == 0) {
    fb_clear(0);
    display_set_cursor(0, 0);
    display_set_front_back_color(0, 255);
    printf("== %s ==\n\n", sd_albums[album_idx]);
    display_set_front_back_color(255, 0);
    printf("Aucun fichier .raw\ndans cet album.\n\n");
    printf("FIRE2 : retour albums\n");
    while (!(*BUTTONS & BTN_FIRE2)) { }
    *SNDGEN = 1;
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
    // Respiration PWM douce sur les LEDs (1..200)
    int br = pulse & 255;
    *LIGHTSHOW = (br > 128) ? (256 - br) : (br > 0 ? br : 1);
    printf("== %s ==\n\n", sd_albums[album_idx]);

    for (int i = 0; i < sd_n_tracks; ++i) {
      if (i == selected) {
        display_set_front_back_color(0, 255);
      } else {
        display_set_front_back_color(255, 0);
      }
      printf("%d> %s\n", i, sd_tracks[i]);
    }

    display_set_cursor(0, 112);
    display_set_front_back_color(180, 0);
    printf("F1:Lire  F2:Albums      ");

    SIM_PAUSE(1500000);

    int b = *BUTTONS;
    if (b & BTN_DOWN) {
      selected = (selected + 1) % sd_n_tracks;
      *SNDGEN = 1;
      SIM_PAUSE(3000000);
    } else if (b & BTN_UP) {
      selected = (selected - 1 + sd_n_tracks) % sd_n_tracks;
      *SNDGEN = 3;
      SIM_PAUSE(3000000);
    } else if (b & BTN_FIRE1) {
      *SNDGEN = 2;
      SIM_PAUSE(3000000);
      play_song(sd_albums[album_idx], sd_album_paths[album_idx], selected);
      fb_clear(0);
    } else if (b & BTN_FIRE2) {
      *SNDGEN = 1;
      SIM_PAUSE(4000000);
      return;
    }
  }
}

// Menu des albums (repertoires de la carte SD)
void run_audio_player()
{
  if (!sd_mount_and_scan_albums()) {
    return;
  }

  if (sd_n_albums == 0) {
    fb_clear(0);
    display_set_cursor(0, 0);
    display_set_front_back_color(0, 255);
    printf("    ==== ALBUMS ====     \n\n");
    display_set_front_back_color(255, 0);
    printf("Aucun album ni .raw\ntrouve sur la SD.\n\n");
    printf("FIRE2 : retour menu\n");
    while (!(*BUTTONS & BTN_FIRE2)) { }
    *SNDGEN = 1;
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
    int br = pulse & 255;
    *LIGHTSHOW = (br > 128) ? (256 - br) : (br > 0 ? br : 1);
    printf("    ==== ALBUMS ====     \n\n");

    for (int i = 0; i < sd_n_albums; ++i) {
      if (i == selected) {
        display_set_front_back_color(0, 255);
      } else {
        display_set_front_back_color(255, 0);
      }
      printf("%d> %s\n", i, sd_albums[i]);
    }

    display_set_cursor(0, 112);
    display_set_front_back_color(180, 0);
    printf("F1:Ouvrir  F2:Menu      ");

    SIM_PAUSE(1500000);

    int b = *BUTTONS;
    if (b & BTN_DOWN) {
      selected = (selected + 1) % sd_n_albums;
      *SNDGEN = 1;
      SIM_PAUSE(3000000);
    } else if (b & BTN_UP) {
      selected = (selected - 1 + sd_n_albums) % sd_n_albums;
      *SNDGEN = 3;
      SIM_PAUSE(3000000);
    } else if (b & BTN_FIRE1) {
      *SNDGEN = 2;
      SIM_PAUSE(3000000);
      run_track_menu(selected);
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

  int selected = 0;
  int pulse = 0;

  while (1) {
    display_set_cursor(0, 0);
    display_set_front_back_color((pulse + 127) & 255, pulse);
    pulse += 7;
    int br = pulse & 255;
    *LIGHTSHOW = (br > 128) ? (256 - br) : (br > 0 ? br : 1);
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
  *LIGHTSHOW = LIGHTSHOW_OFF;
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
      *LEDS = corners; // affiche le compteur de coins sur les LEDs (mode manuel)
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
