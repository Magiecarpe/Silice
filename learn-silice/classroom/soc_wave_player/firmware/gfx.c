// Modular RGB332 2D graphics primitives for HWFBUFFER (128x128 OLED)
#include "gfx.h"
#include "display.h"

void gfx_clear(unsigned char color)
{
  volatile unsigned char *fb = display_framebuffer();
  for (int i = 0; i < 128 * 128; ++i) {
    fb[i] = color;
  }
}

void gfx_pixel(int x, int y, unsigned char color)
{
  if ((unsigned int)x >= 128U || (unsigned int)y >= 128U) {
    return;
  }
  display_framebuffer()[y + (x << 7)] = color;
}

void gfx_hline(int x, int y, int len, unsigned char color)
{
  if ((unsigned int)y >= 128U || len <= 0) {
    return;
  }
  int x0 = x < 0 ? 0 : x;
  int x1 = x + len;
  if (x1 > 128) {
    x1 = 128;
  }
  volatile unsigned char *fb = display_framebuffer();
  for (int px = x0; px < x1; ++px) {
    fb[y + (px << 7)] = color;
  }
}

void gfx_vline(int x, int y, int len, unsigned char color)
{
  if ((unsigned int)x >= 128U || len <= 0) {
    return;
  }
  int y0 = y < 0 ? 0 : y;
  int y1 = y + len;
  if (y1 > 128) {
    y1 = 128;
  }
  volatile unsigned char *fb = display_framebuffer();
  int col = x << 7;
  for (int py = y0; py < y1; ++py) {
    fb[py + col] = color;
  }
}

void gfx_rect(int x, int y, int w, int h, unsigned char color)
{
  if (w <= 0 || h <= 0) {
    return;
  }
  int x0 = x < 0 ? 0 : x;
  int y0 = y < 0 ? 0 : y;
  int x1 = x + w;
  int y1 = y + h;
  if (x1 > 128) x1 = 128;
  if (y1 > 128) y1 = 128;
  volatile unsigned char *fb = display_framebuffer();
  for (int px = x0; px < x1; ++px) {
    int col = px << 7;
    for (int py = y0; py < y1; ++py) {
      fb[py + col] = color;
    }
  }
}

void gfx_box(int x, int y, int w, int h, unsigned char color)
{
  if (w <= 0 || h <= 0) {
    return;
  }
  gfx_hline(x, y, w, color);
  gfx_hline(x, y + h - 1, w, color);
  gfx_vline(x, y, h, color);
  gfx_vline(x + w - 1, y, h, color);
}

void gfx_bar(int x, int y, int w, int h, int val, int max_val,
             unsigned char fg, unsigned char bg)
{
  if (w <= 0 || h <= 0) {
    return;
  }
  int fill = 0;
  if (max_val > 0 && val > 0) {
    if (val >= max_val) {
      fill = w;
    } else {
      fill = (val * w) / max_val;
    }
  }
  if (fill > 0) {
    gfx_rect(x, y, fill, h, fg);
  }
  if (fill < w) {
    gfx_rect(x + fill, y, w - fill, h, bg);
  }
}

void gfx_char(int x, int y, unsigned char fg, unsigned char bg, char c)
{
  display_set_cursor(x, y);
  display_set_front_back_color(fg, bg);
  display_putchar((unsigned char)c);
}

void gfx_text(int x, int y, unsigned char fg, unsigned char bg, const char *s)
{
  display_set_cursor(x, y);
  display_set_front_back_color(fg, bg);
  while (*s) {
    display_putchar((unsigned char)*s);
    ++s;
  }
}
