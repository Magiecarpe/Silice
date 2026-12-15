// ULX3S Mini-Console & Wave Player (Complete Final Firmware)
// Controlled by software feature flags in firmware/proj_config.h
// and hardware feature flags at top of final.si.
#include "config.h"
#include "std.h"
#include "oled.h"
#include "display.h"
#include "printf.h"

#include "proj_config.h"
#include "hw_regs.h"
#include "gfx.h"
#include "input.h"
#include "storage.h"
#include "player.h"
#include "hw_lab.h"
#include "game_dvd.h"
#include "game_snake.h"
#include "game_mines.h"

#ifndef HWFBUFFER
#error step_final requires HWFBUFFER defined (use make final or make step7)
#endif

// Dynamic menu built directly from ENABLE_* flags in features.h
enum {
  ACT_AUDIO = 1,
  ACT_SNAKE,
  ACT_MINES,
  ACT_DVD,
  ACT_HWLAB,
  ACT_SYSTEST
};

typedef struct {
  int         action;
  const char *name;
  const char *hint;
} MenuEntry;

static const MenuEntry s_menu[] = {
#if ENABLE_AUDIO_PLAYER
  { ACT_AUDIO,   "Lecteur Audio", "SD .raw + DAC + VU"    },
#endif
#if ENABLE_GAME_SNAKE
  { ACT_SNAKE,   "Snake",         "Fleches F1:P F2:Quit"  },
#endif
#if ENABLE_GAME_MINES
  { ACT_MINES,   "Demineur",      "F1:Ouv F2:Drap/Long:Q" },
#endif
#if ENABLE_GAME_DVD
  { ACT_DVD,     "DVD Bounce",    "U/D:Vit F1:P F2:Quit"  },
#endif
#if ENABLE_HW_LAB
  { ACT_HWLAB,   "Labo Materiel", "DAC/Echo/Filtres/RNG"  },
#endif
#if ENABLE_SYSTEM_TEST
  { ACT_SYSTEST, "Test Systeme",  "SD / RGB / Btns / Son" },
#endif
};

#define MENU_ITEMS ((int)(sizeof(s_menu) / sizeof(s_menu[0])))

static const unsigned char s_banner_cols[6] = {
  COL_CYAN, COL_YELLOW, COL_MAGENTA, COL_GREEN, COL_ORANGE, COL_RED
};

static SaveData s_save;

static void draw_menu_item(int i, int selected)
{
  int y = 21 + i * 13;
  unsigned char bg = selected ? COL_CYAN  : COL_BLACK;
  unsigned char fg = selected ? COL_BLACK : COL_WHITE;

  gfx_rect(4, y, 120, 12, bg);
  if (selected) {
    gfx_box(4, y, 120, 12, COL_WHITE);
  }
  display_set_cursor(8, y + 2);
  display_set_front_back_color(fg, bg);
  printf("%s", s_menu[i].name);

  unsigned char tag_fg = selected ? COL_DBLUE : COL_YELLOW;
  display_set_cursor(84, y + 2);
  display_set_front_back_color(tag_fg, bg);

  int act = s_menu[i].action;
  if (act == ACT_AUDIO) {
    display_set_front_back_color(selected ? COL_DBLUE : (storage_is_mounted() ? COL_GREEN : COL_ORANGE), bg);
    printf(storage_is_mounted() ? "[SD]" : "[--]");
  } else if (act == ACT_SNAKE && s_save.best_snake > 0) {
    printf("Hi:%d", s_save.best_snake);
  } else if (act == ACT_MINES && s_save.best_mines_sec > 0) {
    printf("%ds", s_save.best_mines_sec);
  } else if (act == ACT_DVD && s_save.best_dvd > 0) {
    printf("R:%d", s_save.best_dvd);
  } else if (act == ACT_HWLAB) {
    display_set_front_back_color(selected ? COL_DBLUE : COL_MAGENTA, bg);
    printf("[HW]");
  }
}

static void draw_menu_hint(int selected)
{
  gfx_rect(0, 102, 128, 26, COL_DARKBG);
  gfx_hline(0, 102, 128, COL_DCYAN);
  gfx_text(4, 106, COL_CYAN, COL_DARKBG, s_menu[selected].hint);
  gfx_text(4, 117, COL_LGRAY, COL_DARKBG, "UP/DN:Choix  F1:OK");
}

static int run_main_menu(void)
{
  input_wait_release(BTN_ALL);
  hw_fx_clear_shake();
  gfx_clear(COL_BLACK);
  *LEDS = 0;

  int selected = 0;
  int bcol = 0;
  unsigned int banner_tm = time_now();

  gfx_rect(0, 0, 128, 16, s_banner_cols[bcol]);
  gfx_text(14, 4, COL_BLACK, s_banner_cols[bcol], "=== ULX3S OS ===");

  for (int i = 0; i < MENU_ITEMS; ++i) {
    draw_menu_item(i, i == selected);
  }
  draw_menu_hint(selected);

  while (1) {
    input_update();

    if (time_elapsed_ms(banner_tm, 400U)) {
      banner_tm = time_now();
      bcol = (bcol + 1) % 6;
      gfx_rect(0, 0, 128, 16, s_banner_cols[bcol]);
      gfx_text(14, 4, COL_BLACK, s_banner_cols[bcol], "=== ULX3S OS ===");
    }

    if (input_pressed(BTN_DOWN)) {
      int old = selected;
      selected = (selected + 1) % MENU_ITEMS;
      draw_menu_item(old, 0);
      draw_menu_item(selected, 1);
      draw_menu_hint(selected);
      snd_low();
    } else if (input_pressed(BTN_UP)) {
      int old = selected;
      selected = (selected + MENU_ITEMS - 1) % MENU_ITEMS;
      draw_menu_item(old, 0);
      draw_menu_item(selected, 1);
      draw_menu_hint(selected);
      snd_mid();
    } else if (input_pressed(BTN_FIRE1)) {
      snd_jingle();
      input_wait_release(BTN_FIRE1);
      return s_menu[selected].action;
    }
  }
}

#if ENABLE_SYSTEM_TEST
static void draw_btn_box(int x, int y, const char *lbl, int active)
{
  unsigned char bg = active ? COL_GREEN : COL_DGRAY;
  unsigned char fg = active ? COL_BLACK : COL_WHITE;
  gfx_rect(x, y, 22, 13, bg);
  gfx_box(x, y, 22, 13, active ? COL_WHITE : COL_GRAY);
  gfx_text(x + 4, y + 3, fg, bg, lbl);
}

static void run_system_test(void)
{
  input_wait_release(BTN_ALL);
  gfx_clear(COL_BLACK);
  gfx_rect(0, 0, 128, 14, COL_DBLUE);
  gfx_text(16, 3, COL_YELLOW, COL_DBLUE, "TEST SYSTEME");

#if ENABLE_AUDIO_PLAYER
  unsigned int total_bytes = 0;
  int n_files = storage_stats(&total_bytes);
  display_set_cursor(4, 17);
  if (storage_is_mounted()) {
    display_set_front_back_color(COL_GREEN, COL_BLACK);
    printf("SD:%df %dKo", n_files, (int)(total_bytes >> 10));
  } else {
    display_set_front_back_color(COL_ORANGE, COL_BLACK);
    printf("SD: non montee");
  }
#else
  gfx_text(4, 17, COL_LGRAY, COL_BLACK, "SD: desactive");
#endif

  for (int x = 0; x < 120; ++x) {
    unsigned char r = (unsigned char)((x * 8) / 120);
    unsigned char g = (unsigned char)(((119 - x) * 8) / 120);
    gfx_vline(4 + x, 28, 5, RGB(r, 0, 0));
    gfx_vline(4 + x, 33, 5, RGB(0, g, 0));
    gfx_vline(4 + x, 38, 5, RGB(0, 0, (x * 4) / 120));
  }

  display_set_cursor(4, 47);
  display_set_front_back_color(COL_YELLOW, COL_BLACK);
  printf("Sn:%d Mi:%ds Dv:%d", s_save.best_snake, s_save.best_mines_sec, s_save.best_dvd);

  gfx_text(4, 58, COL_LGRAY, COL_BLACK, "Boutons:");
  gfx_text(4, 108, COL_CYAN, COL_BLACK, "F1:Jingle U/R:Mid");
  gfx_text(4, 118, COL_ORANGE, COL_BLACK, "F2 long: Menu");

  int prev_state = -1;
  unsigned int led_tm = time_now();
  unsigned char led_pat = 1;

  while (1) {
    input_update();

    if (input_held(BTN_FIRE2) && input_held_ms(BTN_FIRE2) >= 650U) {
      snd_low();
      *LEDS = 0;
      input_wait_release(BTN_FIRE2);
      return;
    }

    if (input_pressed(BTN_FIRE1)) snd_jingle();
    if (input_pressed(BTN_LEFT) || input_pressed(BTN_DOWN)) snd_low();
    if (input_pressed(BTN_RIGHT) || input_pressed(BTN_UP))  snd_mid();

    int cur = (*BUTTONS) & BTN_ALL;
    if (cur != prev_state) {
      prev_state = cur;
      draw_btn_box(28, 69, "UP", (cur & BTN_UP)    != 0);
      draw_btn_box(4,  84, "LT", (cur & BTN_LEFT)  != 0);
      draw_btn_box(28, 84, "DN", (cur & BTN_DOWN)  != 0);
      draw_btn_box(52, 84, "RT", (cur & BTN_RIGHT) != 0);
      draw_btn_box(84, 69, "F1", (cur & BTN_FIRE1) != 0);
      draw_btn_box(84, 84, "F2", (cur & BTN_FIRE2) != 0);
    }

    if (time_elapsed_ms(led_tm, 120U)) {
      led_tm = time_now();
      *LEDS = led_pat;
      led_pat = (led_pat == 128) ? 1 : (unsigned char)(led_pat << 1);
    }
  }
}
#endif

static void show_boot_screen(void)
{
  storage_init_defaults(&s_save);
  hw_fx_set_base(GFX_FILTER_RGB, 0, 0);
  hw_dsp_apply(DAC_MODE_SIGMAD, 0, 1);

  gfx_clear(COL_DARKBG);
  gfx_box(4, 4, 120, 120, COL_CYAN);
  gfx_text(24, 34, COL_YELLOW, COL_DARKBG, "ULX3S CONSOLE");
  gfx_text(22, 48, COL_CYAN,   COL_DARKBG, "& WAVE PLAYER");
  gfx_text(18, 72, COL_GREEN,  COL_DARKBG, "RGB332 + DSP HW");
  gfx_text(22, 86, COL_LGRAY,  COL_DARKBG,
           hw_rng_read() ? "HWRNG: ACTIF" : "RNG: LOGICIEL");
  pause(500 * CYCLES_PER_MS);
}

void main(void)
{
  f_putchar = display_putchar;
  oled_init();
  oled_fullscreen();
  oled_clear(0);
#if ENABLE_AUDIO_PLAYER
  player_clear_audio();
#endif

  rng_mix(rdcycle());
  show_boot_screen();

  while (1) {
    int action = run_main_menu();
#if ENABLE_AUDIO_PLAYER
    if (action == ACT_AUDIO) {
      if (!storage_is_mounted()) {
        gfx_clear(COL_BLACK);
        gfx_rect(0, 0, 128, 16, COL_DCYAN);
        gfx_text(14, 4, COL_WHITE, COL_DCYAN, "LECTEUR AUDIO");
        gfx_text(12, 48, COL_CYAN, COL_BLACK, "Montage carte SD...");
        if (storage_mount()) {
          storage_load_config(&s_save);
        }
      }
      int dirty = run_audio_player(&s_save);
      if (dirty) {
        storage_write_save(&s_save);
      }
    }
#endif
#if ENABLE_GAME_SNAKE
    if (action == ACT_SNAKE) {
      int new_hi = run_game_snake(s_save.best_snake);
      if (new_hi > s_save.best_snake) {
        s_save.best_snake = new_hi;
        storage_write_save(&s_save);
      }
    }
#endif
#if ENABLE_GAME_MINES
    if (action == ACT_MINES) {
      int new_t = run_game_mines(s_save.best_mines_sec);
      if (new_t > 0 && (s_save.best_mines_sec == 0 || new_t < s_save.best_mines_sec)) {
        s_save.best_mines_sec = new_t;
        storage_write_save(&s_save);
      }
    }
#endif
#if ENABLE_GAME_DVD
    if (action == ACT_DVD) {
      int new_hi = run_game_dvd(s_save.best_dvd);
      if (new_hi > s_save.best_dvd) {
        s_save.best_dvd = new_hi;
        storage_write_save(&s_save);
      }
    }
#endif
#if ENABLE_HW_LAB
    if (action == ACT_HWLAB) {
      run_hw_lab();
    }
#endif
#if ENABLE_SYSTEM_TEST
    if (action == ACT_SYSTEST) {
      run_system_test();
    }
#endif
  }
}
