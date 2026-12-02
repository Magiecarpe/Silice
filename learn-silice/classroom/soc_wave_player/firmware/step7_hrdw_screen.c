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

void main()
{
  // install putchar handler for printf
  f_putchar = display_putchar;
  // init display
  oled_init();
  oled_fullscreen();
  oled_clear(0);
  // print message
  display_set_cursor(0,0);
  display_set_front_back_color(255,0);

  // gradient background
  for (int i = 0 ; i < 128; ++i) {
    for (int j = 0 ; j < 128; ++j) {
      display_framebuffer()[i + (j << 7)] = i;
    }
  }

  // bouncing text
  int dx = 2;
  int dy = 2;
  int x  = 0;
  int y  = 8;
  int corners = 0; 
  int seuil_corner = 0;
  while (1) {
    display_set_cursor(0,0);
    printf("Coins atteints : %d", corners);
    display_set_cursor(x,y);
    printf("Hello world!"); // 
    pause(500000);
    for (int i = y; i < y + 8; i++) {
      for (int j = x; j < x + 60; j++) {
         display_framebuffer()[i + (j << 7)] = i;
      }
    }
    x += dx;
    if (x > 68) {
      x  = 68;
      dx = -dx;
      seuil_corner += 1;
      *SNDGEN = 1;
    } else if (x < 0) {
      x  = 0;
      dx = -dx;
      seuil_corner += 1;
      *SNDGEN = 1;
    }
    y += dy;
    if (y > 120) {
      y  = 120;
      dy = -dy;
      seuil_corner += 1;
      *SNDGEN = 1;
    } else if (y < 8) {
      y  = 8;
      dy = -dy;
      seuil_corner += 1;
      *SNDGEN = 1;
    }
    if (seuil_corner == 2) {
      corners += 1;
      *SNDGEN = 2;
    }
    seuil_corner = 0;
  }

}
