// Minesweeper (Demineur) 12x11 grid on 128x128 RGB332 OLED
// Features: first-click safe, iterative BFS flood-fill, chord reveal, short/long FIRE2
#include "game_mines.h"
#include "gfx.h"
#include "input.h"
#include "display.h"
#include "printf.h"

#define MW        12
#define MH        11
#define MCELL     10
#define MOX       4
#define MOY       16
#define MCOUNT    (MW * MH)
#define NUM_MINES 16

#define CELL_MINE 0x01
#define CELL_OPEN 0x02
#define CELL_FLAG 0x04

static unsigned char s_grid[MH][MW];
static unsigned char s_adj[MH][MW];

// Iterative BFS queue (zero recursion -> stack-safe)
static unsigned char s_bfsx[MCOUNT];
static unsigned char s_bfsy[MCOUNT];

static const unsigned char s_num_colors[9] = {
  COL_BLACK,   // 0 (unused)
  COL_CYAN,    // 1
  COL_GREEN,   // 2
  COL_RED,     // 3
  COL_MAGENTA, // 4
  COL_ORANGE,  // 5
  COL_YELLOW,  // 6
  COL_WHITE,   // 7
  COL_LGRAY,   // 8
};

static void draw_cell(int x, int y, int is_cursor, int game_over, int boom_x, int boom_y)
{
  int px = MOX + x * MCELL;
  int py = MOY + y * MCELL;
  unsigned char st = s_grid[y][x];

  if (st & CELL_OPEN) {
    if (st & CELL_MINE) {
      unsigned char bg = (x == boom_x && y == boom_y) ? COL_RED : COL_DRED;
      gfx_rect(px, py, MCELL, MCELL, bg);
      gfx_box(px, py, MCELL, MCELL, COL_BLACK);
      // Mine icon
      gfx_rect(px + 3, py + 3, 4, 4, COL_BLACK);
      gfx_pixel(px + 4, py + 2, COL_BLACK);
      gfx_pixel(px + 5, py + 7, COL_BLACK);
      gfx_pixel(px + 2, py + 4, COL_BLACK);
      gfx_pixel(px + 7, py + 5, COL_BLACK);
      gfx_pixel(px + 4, py + 4, COL_WHITE);
    } else {
      gfx_rect(px, py, MCELL, MCELL, COL_DARKBG);
      gfx_box(px, py, MCELL, MCELL, COL_BLACK);
      unsigned char n = s_adj[y][x];
      if (n > 0) {
        gfx_char(px + 3, py + 1, s_num_colors[n], COL_DARKBG, (char)('0' + n));
      }
    }
  } else {
    // Hidden 3D beveled tile
    gfx_rect(px, py, MCELL, MCELL, COL_GRAY);
    gfx_hline(px, py, MCELL - 1, COL_LGRAY);
    gfx_vline(px, py, MCELL - 1, COL_LGRAY);
    gfx_hline(px, py + MCELL - 1, MCELL, COL_DGRAY);
    gfx_vline(px + MCELL - 1, py, MCELL, COL_DGRAY);

    if (st & CELL_FLAG) {
      if (game_over && !(st & CELL_MINE)) {
        // Wrong flag indicator
        gfx_char(px + 3, py + 1, COL_YELLOW, COL_GRAY, 'X');
      } else {
        // Red flag + black pole
        gfx_vline(px + 5, py + 2, 6, COL_BLACK);
        gfx_hline(px + 3, py + 7, 5, COL_BLACK);
        gfx_rect(px + 2, py + 2, 3, 3, COL_RED);
      }
    }
  }

  if (is_cursor) {
    gfx_box(px, py, MCELL, MCELL, COL_YELLOW);
  }
}

static void draw_hud(int mines_left, int elapsed_sec, int status)
{
  // status: 0 = playing, 1 = win, -1 = boom
  gfx_rect(0, 0, 128, 15, COL_DARKBG);
  gfx_hline(0, 15, 128, COL_DCYAN);

  display_set_cursor(3, 4);
  display_set_front_back_color(mines_left < 0 ? COL_RED : COL_ORANGE, COL_DARKBG);
  printf("M:%d", mines_left);

  if (status == 1) {
    gfx_text(44, 4, COL_YELLOW, COL_DARKBG, "WIN!");
  } else if (status == -1) {
    gfx_text(44, 4, COL_RED, COL_DARKBG, "BOOM");
  } else {
    gfx_text(42, 4, COL_GREEN, COL_DARKBG, "MINE");
  }

  int mins = elapsed_sec / 60;
  int secs = elapsed_sec % 60;
  if (mins > 99) mins = 99;
  display_set_cursor(80, 4);
  display_set_front_back_color(COL_WHITE, COL_DARKBG);
  printf("%d:%d%d", mins, secs / 10, secs % 10);
}

static void place_mines_safe(int safe_x, int safe_y)
{
  int placed = 0;
  while (placed < NUM_MINES) {
    int x = rng_range(MW);
    int y = rng_range(MH);
    int dx = x - safe_x;
    int dy = y - safe_y;
    if (dx >= -1 && dx <= 1 && dy >= -1 && dy <= 1) {
      continue; // Keep 3x3 zone around first click safe
    }
    if (!(s_grid[y][x] & CELL_MINE)) {
      s_grid[y][x] |= CELL_MINE;
      ++placed;
    }
  }

  // Compute adjacency counts
  for (int y = 0; y < MH; ++y) {
    for (int x = 0; x < MW; ++x) {
      unsigned char cnt = 0;
      for (int dy = -1; dy <= 1; ++dy) {
        for (int dx = -1; dx <= 1; ++dx) {
          if (dx == 0 && dy == 0) continue;
          int nx = x + dx;
          int ny = y + dy;
          if (nx >= 0 && nx < MW && ny >= 0 && ny < MH) {
            if (s_grid[ny][nx] & CELL_MINE) {
              ++cnt;
            }
          }
        }
      }
      s_adj[y][x] = cnt;
    }
  }
}

// Returns: 0 = ok, -1 = hit mine; updates *opened_count
static int reveal_cell(int sx, int sy, int *opened_count, int cx, int cy, int *boom_x, int *boom_y)
{
  if (s_grid[sy][sx] & (CELL_OPEN | CELL_FLAG)) {
    return 0;
  }
  if (s_grid[sy][sx] & CELL_MINE) {
    s_grid[sy][sx] |= CELL_OPEN;
    *boom_x = sx;
    *boom_y = sy;
    return -1;
  }

  // Iterative BFS flood-fill
  int qhead = 0;
  int qtail = 0;
  s_grid[sy][sx] |= CELL_OPEN;
  ++(*opened_count);
  s_bfsx[qtail] = (unsigned char)sx;
  s_bfsy[qtail] = (unsigned char)sy;
  ++qtail;

  while (qhead < qtail) {
    int x = s_bfsx[qhead];
    int y = s_bfsy[qhead];
    ++qhead;
    draw_cell(x, y, (x == cx && y == cy), 0, -1, -1);

    if (s_adj[y][x] == 0) {
      for (int dy = -1; dy <= 1; ++dy) {
        for (int dx = -1; dx <= 1; ++dx) {
          if (dx == 0 && dy == 0) continue;
          int nx = x + dx;
          int ny = y + dy;
          if (nx >= 0 && nx < MW && ny >= 0 && ny < MH) {
            if (!(s_grid[ny][nx] & (CELL_OPEN | CELL_FLAG | CELL_MINE))) {
              s_grid[ny][nx] |= CELL_OPEN;
              ++(*opened_count);
              s_bfsx[qtail] = (unsigned char)nx;
              s_bfsy[qtail] = (unsigned char)ny;
              ++qtail;
            }
          }
        }
      }
    }
  }
  return 0;
}

int run_game_mines(int best_time_sec)
{
  input_wait_release(BTN_ALL);

  while (1) {
    gfx_clear(COL_BLACK);
    for (int y = 0; y < MH; ++y) {
      for (int x = 0; x < MW; ++x) {
        s_grid[y][x] = 0;
        s_adj[y][x]  = 0;
      }
    }

    int cx = MW / 2;
    int cy = MH / 2;
    int first_click = 1;
    int flags = 0;
    int opened = 0;
    int safe_total = MCOUNT - NUM_MINES;
    int elapsed_sec = 0;
    int last_shown_sec = -1;
    int status = 0; // 0=playing, 1=win, -1=boom
    int boom_x = -1, boom_y = -1;
    unsigned int sec_tm = time_now();

    // Key repeat state for arrows
    int rep_btn = 0;
    unsigned int rep_tm = time_now();
    int rep_started = 0;

    for (int y = 0; y < MH; ++y) {
      for (int x = 0; x < MW; ++x) {
        draw_cell(x, y, (x == cx && y == cy), 0, -1, -1);
      }
    }
    draw_hud(NUM_MINES, 0, 0);
    *LEDS = 0;

    while (status == 0) {
      input_update();

      // Long press FIRE2 (>= 650 ms) quits to menu
      if (input_held(BTN_FIRE2) && input_held_ms(BTN_FIRE2) >= 650U) {
        snd_low();
        input_wait_release(BTN_FIRE2);
        return best_time_sec;
      }

      // Short press FIRE2 toggles flag on release
      if (input_released(BTN_FIRE2) && input_last_release_ms(BTN_FIRE2) < 650U) {
        if (!(s_grid[cy][cx] & CELL_OPEN)) {
          if (s_grid[cy][cx] & CELL_FLAG) {
            s_grid[cy][cx] &= (unsigned char)~CELL_FLAG;
            --flags;
            snd_low();
          } else {
            s_grid[cy][cx] |= CELL_FLAG;
            ++flags;
            snd_mid();
          }
          draw_cell(cx, cy, 1, 0, -1, -1);
          draw_hud(NUM_MINES - flags, elapsed_sec, 0);
          *LEDS = flags;
        }
      }

      // Directional cursor movement with smooth repeat
      int move = 0;
      if (input_pressed(BTN_UP))         { move = BTN_UP;    rep_btn = BTN_UP;    rep_tm = time_now(); rep_started = 0; }
      else if (input_pressed(BTN_DOWN))  { move = BTN_DOWN;  rep_btn = BTN_DOWN;  rep_tm = time_now(); rep_started = 0; }
      else if (input_pressed(BTN_LEFT))  { move = BTN_LEFT;  rep_btn = BTN_LEFT;  rep_tm = time_now(); rep_started = 0; }
      else if (input_pressed(BTN_RIGHT)) { move = BTN_RIGHT; rep_btn = BTN_RIGHT; rep_tm = time_now(); rep_started = 0; }
      else if (rep_btn && input_held(rep_btn)) {
        unsigned int wait_ms = rep_started ? 105U : 250U;
        if (time_elapsed_ms(rep_tm, wait_ms)) {
          move = rep_btn;
          rep_tm = time_now();
          rep_started = 1;
        }
      } else {
        rep_btn = 0;
      }

      if (move) {
        int old_x = cx;
        int old_y = cy;
        if (move == BTN_UP)         cy = (cy + MH - 1) % MH;
        else if (move == BTN_DOWN)  cy = (cy + 1) % MH;
        else if (move == BTN_LEFT)  cx = (cx + MW - 1) % MW;
        else if (move == BTN_RIGHT) cx = (cx + 1) % MW;
        draw_cell(old_x, old_y, 0, 0, -1, -1);
        draw_cell(cx, cy, 1, 0, -1, -1);
      }

      // FIRE1: reveal cell (or chord on already open numbered cell)
      if (input_pressed(BTN_FIRE1)) {
        if (first_click) {
          place_mines_safe(cx, cy);
          first_click = 0;
          sec_tm = time_now();
          elapsed_sec = 0;
        }

        if (!(s_grid[cy][cx] & CELL_OPEN)) {
          if (!(s_grid[cy][cx] & CELL_FLAG)) {
            if (reveal_cell(cx, cy, &opened, cx, cy, &boom_x, &boom_y) < 0) {
              status = -1;
            } else {
              int pan = (cx < 4) ? SYNTH_PAN_LEFT : (cx >= 8 ? SYNTH_PAN_RIGHT : SYNTH_PAN_CENTER);
              hw_synth_play(587, 5, SYNTH_WAVE_SQUARE, pan, 1);
            }
          }
        } else if (s_adj[cy][cx] > 0) {
          // Chord reveal if adjacent flags == number
          int adj_flags = 0;
          for (int dy = -1; dy <= 1; ++dy) {
            for (int dx = -1; dx <= 1; ++dx) {
              if (dx == 0 && dy == 0) continue;
              int nx = cx + dx;
              int ny = cy + dy;
              if (nx >= 0 && nx < MW && ny >= 0 && ny < MH) {
                if (s_grid[ny][nx] & CELL_FLAG) {
                  ++adj_flags;
                }
              }
            }
          }
          if (adj_flags == s_adj[cy][cx]) {
            int hit = 0;
            for (int dy = -1; dy <= 1 && !hit; ++dy) {
              for (int dx = -1; dx <= 1 && !hit; ++dx) {
                if (dx == 0 && dy == 0) continue;
                int nx = cx + dx;
                int ny = cy + dy;
                if (nx >= 0 && nx < MW && ny >= 0 && ny < MH) {
                  if (reveal_cell(nx, ny, &opened, cx, cy, &boom_x, &boom_y) < 0) {
                    hit = 1;
                    status = -1;
                  }
                }
              }
            }
            if (!hit) {
              snd_mid();
            }
          }
        }

        if (status == 0 && opened >= safe_total) {
          status = 1;
        }
      }

      // 1-second timer update
      if (!first_click && time_elapsed_ms(sec_tm, 1000U)) {
        sec_tm += 1000U * CYCLES_PER_MS;
        ++elapsed_sec;
        if (elapsed_sec != last_shown_sec) {
          last_shown_sec = elapsed_sec;
          draw_hud(NUM_MINES - flags, elapsed_sec, 0);
        }
      }
    }

    // End of game: reveal mines or flag remaining mines
    if (status == -1) {
      hw_synth_noise(1800, 48, SYNTH_PAN_CENTER, 1);
      hw_fx_shake(360, 1);
      *LEDS = 0xAA;
      for (int y = 0; y < MH; ++y) {
        for (int x = 0; x < MW; ++x) {
          if (s_grid[y][x] & CELL_MINE) {
            s_grid[y][x] |= CELL_OPEN;
          }
          draw_cell(x, y, 0, 1, boom_x, boom_y);
        }
      }
      draw_hud(NUM_MINES - flags, elapsed_sec, -1);
    } else {
      hw_synth_play(659, 45, SYNTH_WAVE_CHIME, SYNTH_PAN_CENTER, 1);
      *LEDS = 0xFF;
      if (best_time_sec == 0 || elapsed_sec < best_time_sec) {
        best_time_sec = elapsed_sec > 0 ? elapsed_sec : 1;
      }
      for (int y = 0; y < MH; ++y) {
        for (int x = 0; x < MW; ++x) {
          if ((s_grid[y][x] & CELL_MINE) && !(s_grid[y][x] & CELL_FLAG)) {
            s_grid[y][x] |= CELL_FLAG;
            draw_cell(x, y, 0, 0, -1, -1);
          }
        }
      }
      draw_hud(0, elapsed_sec, 1);
    }

    // Brief pause to admire the board, then prompt replay/menu on bottom bar
    input_wait_release(BTN_ALL);
    gfx_rect(8, 108, 112, 18, COL_BLACK);
    gfx_box(8, 108, 112, 18, status == 1 ? COL_YELLOW : COL_RED);
    gfx_text(13, 113, COL_CYAN, COL_BLACK, "F1:Rejouer F2:Menu");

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
        return best_time_sec;
      }
    }
  }
}
