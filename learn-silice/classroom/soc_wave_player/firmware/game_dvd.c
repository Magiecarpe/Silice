// DVD Bounce mini-game (RGB332 + non-blocking controls)
#include "game_dvd.h"
#include "gfx.h"
#include "input.h"
#include "display.h"
#include "printf.h"

#define DVD_N_COLORS 6
static const unsigned char s_dvd_colors[DVD_N_COLORS] = {
  COL_CYAN,
  COL_YELLOW,
  COL_MAGENTA,
  COL_GREEN,
  COL_ORANGE,
  COL_RED,
};

static unsigned char dvd_bg(int y)
{
  if (y < 8) {
    return COL_DARKBG;
  }
  return RGB(0, (y - 8) >> 5, (y - 8) >> 5);
}

static void dvd_draw_bg_rect(int x, int y, int w, int h)
{
  volatile unsigned char *fb = display_framebuffer();
  int x0 = x < 0 ? 0 : x;
  int y0 = y < 0 ? 0 : y;
  int x1 = x + w > 128 ? 128 : x + w;
  int y1 = y + h > 128 ? 128 : y + h;
  for (int py = y0; py < y1; ++py) {
    unsigned char c = dvd_bg(py);
    for (int px = x0; px < x1; ++px) {
      fb[py + (px << 7)] = c;
    }
  }
}

static void dvd_draw_hud(int corners, int best, int delay_ms)
{
  gfx_rect(0, 0, 128, 8, COL_DARKBG);
  display_set_cursor(2, 0);
  display_set_front_back_color(COL_YELLOW, COL_DARKBG);
  printf("Coins:%d Rec:%d", corners, best);
  display_set_cursor(96, 0);
  display_set_front_back_color(COL_CYAN, COL_DARKBG);
  printf("%dms", delay_ms);
}

int run_game_dvd(int best_corners)
{
  input_wait_release(BTN_ALL);
  dvd_draw_bg_rect(0, 0, 128, 128);

  int dx = 2;
  int dy = 2;
  int x  = 0;
  int y  = 8;
  int corners = 0;
  int col_idx = 0;
  int delay_ms = 20;
  int paused = 0;
  *LEDS = 0;

  dvd_draw_hud(corners, best_corners, delay_ms);
  gfx_text(x, y, s_dvd_colors[col_idx], COL_BLACK, "Hello world!");
  unsigned int last_step = time_now();

  while (1) {
    input_update();

    if (input_pressed(BTN_FIRE2)) {
      snd_low();
      input_wait_release(BTN_FIRE2);
      break;
    }

    if (input_pressed(BTN_FIRE1)) {
      paused = !paused;
      snd_mid();
      if (paused) {
        gfx_rect(38, 56, 52, 16, COL_BLACK);
        gfx_box(38, 56, 52, 16, COL_YELLOW);
        gfx_text(50, 60, COL_YELLOW, COL_BLACK, "PAUSE");
      } else {
        dvd_draw_bg_rect(38, 56, 52, 16);
        gfx_text(x, y, s_dvd_colors[col_idx], COL_BLACK, "Hello world!");
        last_step = time_now();
      }
    }

    if (input_pressed(BTN_UP) && delay_ms > 8) {
      delay_ms -= 4;
      snd_mid();
      dvd_draw_hud(corners, best_corners, delay_ms);
    } else if (input_pressed(BTN_DOWN) && delay_ms < 60) {
      delay_ms += 4;
      snd_low();
      dvd_draw_hud(corners, best_corners, delay_ms);
    }

    if (!paused && time_elapsed_ms(last_step, (unsigned int)delay_ms)) {
      last_step = time_now();

      // Erase old text
      dvd_draw_bg_rect(x, y, 60, 8);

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
        col_idx = (col_idx + 1) % DVD_N_COLORS;
      }

      if (hit_x && hit_y) {
        corners += 1;
        if (corners > best_corners) {
          best_corners = corners;
        }
        *LEDS = corners;
        hw_synth_play(659, 32, SYNTH_WAVE_CHIME, SYNTH_PAN_CENTER, 1);
        hw_fx_shake(160, 1);
        dvd_draw_hud(corners, best_corners, delay_ms);
      } else if (hit_x) {
        // Stereo pan: left wall -> left ear, right wall -> right ear!
        int pan = (x <= 0) ? SYNTH_PAN_LEFT : SYNTH_PAN_RIGHT;
        hw_synth_play((x <= 0) ? 392 : 440, 6, SYNTH_WAVE_SQUARE, pan, 1);
      } else if (hit_y) {
        hw_synth_play(523, 6, SYNTH_WAVE_SQUARE, SYNTH_PAN_CENTER, 1);
      }

      gfx_text(x, y, s_dvd_colors[col_idx], COL_BLACK, "Hello world!");
    }
  }

  hw_fx_clear_shake();
  return best_corners;
}
