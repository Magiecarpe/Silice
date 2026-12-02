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
    pause(1500000);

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

    pause(speed_pause);

    // retour au menu sur FIRE2
    if (*BUTTONS & BTN_FIRE2) {
      *SNDGEN = 1;
      pause(4000000);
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
