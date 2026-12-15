// Snake arcade game (16x15 grid on 128x128 RGB332 OLED)
#include "game_snake.h"
#include "gfx.h"
#include "input.h"
#include "display.h"
#include "printf.h"

#define SNK_W     16
#define SNK_H     15
#define SNK_CELL  8
#define SNK_YOFF  8
#define SNK_MAX   (SNK_W * SNK_H)

// Directions
#define DIR_UP    0
#define DIR_DOWN  1
#define DIR_LEFT  2
#define DIR_RIGHT 3

static unsigned char s_qx[SNK_MAX];
static unsigned char s_qy[SNK_MAX];
static unsigned char s_occ[SNK_H][SNK_W];

static unsigned char cell_bg(int gx, int gy)
{
  return ((gx + gy) & 1) ? RGB(0, 1, 0) : COL_BLACK;
}

static void draw_empty_cell(int gx, int gy)
{
  gfx_rect(gx * SNK_CELL, SNK_YOFF + gy * SNK_CELL,
           SNK_CELL, SNK_CELL, cell_bg(gx, gy));
}

static void draw_snake_body(int gx, int gy, unsigned char c)
{
  int px = gx * SNK_CELL;
  int py = SNK_YOFF + gy * SNK_CELL;
  gfx_rect(px, py, SNK_CELL, SNK_CELL, cell_bg(gx, gy));
  gfx_rect(px + 1, py + 1, SNK_CELL - 2, SNK_CELL - 2, c);
}

static void draw_snake_head(int gx, int gy, int dir)
{
  int px = gx * SNK_CELL;
  int py = SNK_YOFF + gy * SNK_CELL;
  gfx_rect(px + 1, py + 1, SNK_CELL - 2, SNK_CELL - 2, COL_YELLOW);
  // Two tiny eyes oriented toward movement direction
  if (dir == DIR_RIGHT) {
    gfx_pixel(px + 5, py + 2, COL_BLACK);
    gfx_pixel(px + 5, py + 5, COL_BLACK);
  } else if (dir == DIR_LEFT) {
    gfx_pixel(px + 2, py + 2, COL_BLACK);
    gfx_pixel(px + 2, py + 5, COL_BLACK);
  } else if (dir == DIR_UP) {
    gfx_pixel(px + 2, py + 2, COL_BLACK);
    gfx_pixel(px + 5, py + 2, COL_BLACK);
  } else {
    gfx_pixel(px + 2, py + 5, COL_BLACK);
    gfx_pixel(px + 5, py + 5, COL_BLACK);
  }
}

static void draw_apple(int gx, int gy)
{
  int px = gx * SNK_CELL;
  int py = SNK_YOFF + gy * SNK_CELL;
  gfx_rect(px, py, SNK_CELL, SNK_CELL, cell_bg(gx, gy));
  gfx_rect(px + 2, py + 2, 4, 5, COL_RED);
  gfx_rect(px + 1, py + 3, 6, 3, COL_RED);
  gfx_pixel(px + 4, py + 1, COL_GREEN); // leaf
}

static void draw_hud(int score, int best)
{
  gfx_rect(0, 0, 128, 8, COL_DARKBG);
  display_set_cursor(2, 0);
  display_set_front_back_color(COL_GREEN, COL_DARKBG);
  printf("SNAKE");
  display_set_cursor(36, 0);
  display_set_front_back_color(COL_WHITE, COL_DARKBG);
  printf("S:%d", score);
  display_set_cursor(76, 0);
  display_set_front_back_color(COL_YELLOW, COL_DARKBG);
  printf("HI:%d", best);
}

static int place_apple(int len, int *ax, int *ay)
{
  int empty = SNK_MAX - len;
  if (empty <= 0) {
    return 0;
  }
  int target = rng_range(empty);
  for (int y = 0; y < SNK_H; ++y) {
    for (int x = 0; x < SNK_W; ++x) {
      if (!s_occ[y][x]) {
        if (target == 0) {
          *ax = x;
          *ay = y;
          return 1;
        }
        --target;
      }
    }
  }
  return 0;
}

static void update_leds(int score)
{
  int n = score > 8 ? 8 : score;
  *LEDS = (n == 0) ? 0 : ((1 << n) - 1);
}

static int opposite_dir(int d1, int d2)
{
  return (d1 == DIR_UP && d2 == DIR_DOWN) ||
         (d1 == DIR_DOWN && d2 == DIR_UP) ||
         (d1 == DIR_LEFT && d2 == DIR_RIGHT) ||
         (d1 == DIR_RIGHT && d2 == DIR_LEFT);
}

int run_game_snake(int best_score)
{
  input_wait_release(BTN_ALL);

  while (1) {
    // Draw arena background
    for (int y = 0; y < SNK_H; ++y) {
      for (int x = 0; x < SNK_W; ++x) {
        s_occ[y][x] = 0;
        draw_empty_cell(x, y);
      }
    }

    // Initial snake: length 3 at center, heading right
    int head_idx = 2;
    int tail_idx = 0;
    int len = 3;
    s_qx[0] = 6; s_qy[0] = 7; s_occ[7][6] = 1;
    s_qx[1] = 7; s_qy[1] = 7; s_occ[7][7] = 1;
    s_qx[2] = 8; s_qy[2] = 7; s_occ[7][8] = 1;

    int cur_dir  = DIR_RIGHT;
    int next_dir = DIR_RIGHT;
    int score    = 0;
    int paused   = 0;
    int won      = 0;
    int alive    = 1;

    draw_snake_body(6, 7, COL_DGREEN);
    draw_snake_body(7, 7, COL_GREEN);
    draw_snake_head(8, 7, cur_dir);

    int apple_x = 12, apple_y = 7;
    place_apple(len, &apple_x, &apple_y);
    draw_apple(apple_x, apple_y);

    draw_hud(score, best_score);
    update_leds(score);

    unsigned int last_step = time_now();

    while (alive) {
      input_update();

      if (input_pressed(BTN_FIRE2)) {
        snd_low();
        hw_fx_clear_shake();
        input_wait_release(BTN_FIRE2);
        return best_score;
      }

      if (input_pressed(BTN_FIRE1)) {
        paused = !paused;
        snd_mid();
        if (paused) {
          gfx_rect(38, 56, 52, 16, COL_BLACK);
          gfx_box(38, 56, 52, 16, COL_YELLOW);
          gfx_text(50, 60, COL_YELLOW, COL_BLACK, "PAUSE");
        } else {
          // Redraw covered cells cleanly
          for (int y = 6; y <= 8; ++y) {
            for (int x = 4; x <= 11; ++x) {
              draw_empty_cell(x, y);
            }
          }
          // Redraw snake & apple
          int idx = tail_idx;
          for (int k = 0; k < len; ++k) {
            if (k == len - 1) {
              draw_snake_head(s_qx[idx], s_qy[idx], cur_dir);
            } else {
              draw_snake_body(s_qx[idx], s_qy[idx], (k == 0) ? COL_DGREEN : COL_GREEN);
            }
            idx = (idx + 1) % SNK_MAX;
          }
          draw_apple(apple_x, apple_y);
          last_step = time_now();
        }
      }

      if (!paused) {
        int wanted = -1;
        if (input_pressed(BTN_UP))         wanted = DIR_UP;
        else if (input_pressed(BTN_DOWN))  wanted = DIR_DOWN;
        else if (input_pressed(BTN_LEFT))  wanted = DIR_LEFT;
        else if (input_pressed(BTN_RIGHT)) wanted = DIR_RIGHT;

        if (wanted >= 0 && !opposite_dir(cur_dir, wanted)) {
          next_dir = wanted;
        }

        int step_ms = 170 - score * 4;
        if (step_ms < 70) {
          step_ms = 70;
        }

        if (time_elapsed_ms(last_step, (unsigned int)step_ms)) {
          last_step = time_now();
          cur_dir = next_dir;

          int nx = (int)s_qx[head_idx];
          int ny = (int)s_qy[head_idx];
          if (cur_dir == DIR_UP)         --ny;
          else if (cur_dir == DIR_DOWN)  ++ny;
          else if (cur_dir == DIR_LEFT)  --nx;
          else                           ++nx;

          // Wall collision
          if (nx < 0 || nx >= SNK_W || ny < 0 || ny >= SNK_H) {
            alive = 0;
            break;
          }

          int ate = (nx == apple_x && ny == apple_y);

          // Free tail first if not growing (allows moving into old tail cell)
          if (!ate) {
            int tx = s_qx[tail_idx];
            int ty = s_qy[tail_idx];
            s_occ[ty][tx] = 0;
            draw_empty_cell(tx, ty);
            tail_idx = (tail_idx + 1) % SNK_MAX;
            draw_snake_body(s_qx[tail_idx], s_qy[tail_idx], COL_DGREEN);
          }

          // Self collision
          if (s_occ[ny][nx]) {
            alive = 0;
            break;
          }

          // Turn previous head into body
          draw_snake_body(s_qx[head_idx], s_qy[head_idx], COL_GREEN);

          // Advance head
          head_idx = (head_idx + 1) % SNK_MAX;
          s_qx[head_idx] = (unsigned char)nx;
          s_qy[head_idx] = (unsigned char)ny;
          s_occ[ny][nx]  = 1;
          draw_snake_head(nx, ny, cur_dir);

          if (ate) {
            ++len;
            ++score;
            int new_hi = 0;
            if (score > best_score) {
              best_score = score;
              new_hi = 1;
            }
            draw_hud(score, best_score);
            update_leds(score);
            if (!place_apple(len, &apple_x, &apple_y)) {
              won = 1;
              alive = 0;
              hw_synth_play(587, 45, SYNTH_WAVE_CHIME, SYNTH_PAN_CENTER, 1);
              break;
            }
            draw_apple(apple_x, apple_y);
            int pan = (nx < 5) ? SYNTH_PAN_LEFT : (nx >= 11 ? SYNTH_PAN_RIGHT : SYNTH_PAN_CENTER);
            if (new_hi && (score % 5 == 0)) {
              hw_synth_play(659, 28, SYNTH_WAVE_CHIME, pan, 1);
            } else {
              hw_synth_play(440 + (score & 7) * 55, 9, SYNTH_WAVE_SQUARE, pan, 1);
            }
          }
        }
      }
    }

    // End-of-round overlay
    if (!won) {
      hw_synth_play(330, 35, SYNTH_WAVE_DROP, SYNTH_PAN_CENTER, 1);
      hw_fx_shake(220, 1);
    }
    gfx_rect(14, 38, 100, 56, COL_BLACK);
    gfx_box(14, 38, 100, 56, won ? COL_YELLOW : COL_RED);
    gfx_text(34, 44, won ? COL_YELLOW : COL_RED, COL_BLACK,
             won ? "VICTOIRE !" : "GAME OVER");
    display_set_cursor(24, 58);
    display_set_front_back_color(COL_WHITE, COL_BLACK);
    printf("Score:%d  Hi:%d", score, best_score);
    gfx_text(22, 72, COL_CYAN, COL_BLACK, "FIRE1: Rejouer");
    gfx_text(22, 82, COL_LGRAY, COL_BLACK, "FIRE2: Menu");

    input_wait_release(BTN_ALL);
    while (1) {
      input_update();
      if (input_pressed(BTN_FIRE1)) {
        snd_jingle();
        input_wait_release(BTN_FIRE1);
        break; // replay
      }
      if (input_pressed(BTN_FIRE2)) {
        snd_low();
        hw_fx_clear_shake();
        input_wait_release(BTN_FIRE2);
        return best_score;
      }
    }
  }
}
