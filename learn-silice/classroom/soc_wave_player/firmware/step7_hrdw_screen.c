// @sylefeb 2022-01-10
// MIT license, see LICENSE_MIT in Silice repo root
// https://github.com/sylefeb/Silice/

#include "config.h"
#include "std.h"
#include "oled.h"
#include "display.h"
#include "printf.h"

#ifndef HWFBUFFER
#error This firmware needs HWFBUFFER defined
#endif

#define BTN_FIRE1 (1 << 1)
#define BTN_FIRE2 (1 << 2)
#define BTN_UP    (1 << 3)
#define BTN_DOWN  (1 << 4)
#define BTN_LEFT  (1 << 5)
#define BTN_RIGHT (1 << 6)

// Couleurs RGB332 : r (0..7), g (0..7), b (0..3)
#define RGB(r, g, b) ((((r) & 7) << 5) | (((g) & 7) << 2) | ((b) & 3))

#define COL_BLACK   RGB(0, 0, 0)
#define COL_WHITE   RGB(7, 7, 3)
#define COL_RED     RGB(7, 0, 0)
#define COL_GREEN   RGB(0, 7, 0)
#define COL_BLUE    RGB(0, 0, 3)
#define COL_YELLOW  RGB(7, 7, 0)
#define COL_CYAN    RGB(0, 7, 3)
#define COL_MAGENTA RGB(7, 0, 3)
#define COL_ORANGE  RGB(7, 4, 0)
#define COL_DARKBG  RGB(0, 0, 1)

#define N_COLORS 6
const unsigned char dvd_colors[N_COLORS] = {
  COL_CYAN,
  COL_YELLOW,
  COL_MAGENTA,
  COL_GREEN,
  COL_ORANGE,
  COL_RED,
};

#define N_ITEMS 3
const char *menu_items[N_ITEMS] = {
  "DVD Bounce (normal)",
  "DVD Bounce (rapide)",
  "Test son coin",
};

void fb_clear(unsigned char color)
{
  volatile unsigned char *fb = display_framebuffer();
  for (int i = 0; i < 128 * 128; ++i) {
    fb[i] = color;
  }
}

unsigned char bg_color(int y)
{
  // barre de score sombre en haut, degrade bleu nuit en dessous
  if (y < 8) {
    return COL_DARKBG;
  }
  return RGB(0, (y - 8) >> 5, (y - 8) >> 5);
}

int run_menu()
{
  fb_clear(COL_BLACK);
  *LEDS = 0;

  int selected = 0;
  int color_idx = 0;

  while (1) {
    display_set_cursor(0, 0);
    display_set_front_back_color(COL_BLACK, dvd_colors[color_idx]);
    color_idx = (color_idx + 1) % N_COLORS;
    printf("     ===== MENU =====    \n\n");

    for (int i = 0; i < N_ITEMS; ++i) {
      if (i == selected) {
        display_set_front_back_color(COL_BLACK, COL_CYAN);
      } else {
        display_set_front_back_color(COL_WHITE, COL_BLACK);
      }
      printf("%d> %s\n", i, menu_items[i]);
    }

    display_set_cursor(0, 104);
    display_set_front_back_color(RGB(3, 5, 3), COL_BLACK);
    printf("UP/DOWN : choisir\n");
    printf("FIRE1   : lancer\n");
    printf("FIRE2   : quitter\n");

    // rythme de l'en-tete (~120 ms)
    pause(3000000);

    int b = *BUTTONS;
    if (b & BTN_DOWN) {
      selected = (selected + 1) % N_ITEMS;
      *SNDGEN = 1;
      pause(3000000);
    } else if (b & BTN_UP) {
      selected = (selected - 1 + N_ITEMS) % N_ITEMS;
      *SNDGEN = 3;
      pause(3000000);
    } else if (b & BTN_FIRE1) {
      *SNDGEN = 2;
      pause(4000000);
      return selected;
    }
  }
}

void run_dvd_game(int speed_pause)
{
  volatile unsigned char *fb = display_framebuffer();

  // fond colore (barre sombre en haut + degrade bleu/cyan fonce)
  for (int i = 0; i < 128; ++i) {
    unsigned char c = bg_color(i);
    for (int j = 0; j < 128; ++j) {
      fb[i + (j << 7)] = c;
    }
  }

  // bouncing text
  int dx = 2;
  int dy = 2;
  int x  = 0;
  int y  = 8;
  int corners = 0;
  int col_idx = 0;
  *LEDS = 0;

  while (1) {
    // barre de score en jaune sur bleu fonce
    display_set_cursor(0, 0);
    display_set_front_back_color(COL_YELLOW, COL_DARKBG);
    printf("Coins atteints : %d", corners);

    // logo DVD avec sa couleur courante
    display_set_cursor(x, y);
    display_set_front_back_color(dvd_colors[col_idx], COL_BLACK);
    printf("Hello world!");

    pause(speed_pause);

    // retour au menu sur FIRE2
    if (*BUTTONS & BTN_FIRE2) {
      *SNDGEN = 1;
      pause(4000000);
      break;
    }

    // effacer l'ancien texte en restaurant le fond degrade
    for (int i = y; i < y + 8; ++i) {
      unsigned char c = bg_color(i);
      for (int j = x; j < x + 60; ++j) {
        fb[i + (j << 7)] = c;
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

    if (hit_x || hit_y) {
      // changer la couleur du logo a chaque rebond (comme un vrai logo DVD!)
      col_idx = (col_idx + 1) % N_COLORS;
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

  while (1) {
    int choice = run_menu();
    if (choice == 0) {
      run_dvd_game(500000);
    } else if (choice == 1) {
      run_dvd_game(200000);
    } else if (choice == 2) {
      *SNDGEN = 2;
      pause(8000000);
    }
  }
}
