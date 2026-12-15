// Modular RGB332 2D graphics primitives for HWFBUFFER (128x128 OLED)
#pragma once

// RGB332 packing: r (0..7), g (0..7), b (0..3)
#define RGB(r, g, b) ((unsigned char)((((r) & 7) << 5) | (((g) & 7) << 2) | ((b) & 3)))

// Named palette
#define COL_BLACK   RGB(0, 0, 0)
#define COL_WHITE   RGB(7, 7, 3)
#define COL_RED     RGB(7, 0, 0)
#define COL_DRED    RGB(4, 0, 0)
#define COL_GREEN   RGB(0, 7, 0)
#define COL_DGREEN  RGB(0, 3, 0)
#define COL_BLUE    RGB(0, 0, 3)
#define COL_DBLUE   RGB(0, 0, 1)
#define COL_YELLOW  RGB(7, 7, 0)
#define COL_CYAN    RGB(0, 7, 3)
#define COL_DCYAN   RGB(0, 3, 2)
#define COL_MAGENTA RGB(7, 0, 3)
#define COL_ORANGE  RGB(7, 4, 0)
#define COL_GRAY    RGB(3, 3, 1)
#define COL_DGRAY   RGB(1, 1, 1)
#define COL_LGRAY   RGB(5, 5, 2)
#define COL_DARKBG  RGB(0, 0, 1)

void gfx_clear(unsigned char color);
void gfx_pixel(int x, int y, unsigned char color);
void gfx_hline(int x, int y, int len, unsigned char color);
void gfx_vline(int x, int y, int len, unsigned char color);
void gfx_rect(int x, int y, int w, int h, unsigned char color);
void gfx_box(int x, int y, int w, int h, unsigned char color);
void gfx_bar(int x, int y, int w, int h, int val, int max_val,
             unsigned char fg, unsigned char bg);
void gfx_char(int x, int y, unsigned char fg, unsigned char bg, char c);
void gfx_text(int x, int y, unsigned char fg, unsigned char bg, const char *s);
