// Full SD Wave Player: track browser, RGB332 covers, software volume, VU meter, pause/next/prev
#include "player.h"
#include "gfx.h"
#include "input.h"
#include "config.h"
#include "std.h"
#include "display.h"
#include "printf.h"
#include "fat_io_lib/src/fat_filelib.h"

#define VISIBLE_TRACKS 6
#define ACT_STOP       0
#define ACT_NEXT       1
#define ACT_PREV       2
#define ACT_REPEAT     3

static TrackInfo     s_tracks[MAX_TRACKS];
static unsigned char s_abuf[512];

void player_clear_audio(void)
{
  unsigned int t0 = time_now();
  volatile unsigned char *addr = (volatile unsigned char *)(*AUDIO);
  while (addr == (volatile unsigned char *)(*AUDIO)) {
    if (time_elapsed_ms(t0, 150U)) break;
  }
  for (int b = 0; b < 2; ++b) {
    addr = (volatile unsigned char *)(*AUDIO);
    for (int i = 0; i < 512; ++i) {
      addr[i] = 0;
    }
    t0 = time_now();
    while (addr == (volatile unsigned char *)(*AUDIO)) {
      if (time_elapsed_ms(t0, 150U)) break;
    }
  }
}

static void format_short_name(const char *src, char *dst, int max_chars)
{
  int len = (int)strlen(src);
  // Strip ".raw" suffix for clean display
  if (len > 4 && src[len - 4] == '.') {
    len -= 4;
  }
  if (len > max_chars) {
    len = max_chars;
  }
  for (int i = 0; i < len; ++i) {
    dst[i] = src[i];
  }
  dst[len] = '\0';
}

static void draw_vinyl_art(const char *short_name)
{
  // Retro procedural album cover when no .raw.img is present
  gfx_rect(0, 0, 128, 88, COL_DARKBG);
  gfx_rect(0, 0, 128, 14, COL_DBLUE);
  gfx_hline(0, 14, 128, COL_DCYAN);
  gfx_text(6, 3, COL_YELLOW, COL_DBLUE, short_name);

  // Stylized vinyl disc centered at (64, 51)
  int cx = 64, cy = 51;
  for (int dy = -30; dy <= 30; ++dy) {
    for (int dx = -30; dx <= 30; ++dx) {
      int d2 = dx * dx + dy * dy;
      if (d2 <= 900) { // radius 30
        unsigned char c;
        if (d2 <= 9) {
          c = COL_BLACK;
        } else if (d2 <= 100) {
          c = COL_ORANGE; // label
        } else if ((d2 > 220 && d2 < 250) || (d2 > 440 && d2 < 480) || (d2 > 700 && d2 < 740)) {
          c = COL_GRAY;   // grooves
        } else {
          c = COL_DGRAY;
        }
        gfx_pixel(cx + dx, cy + dy, c);
      }
    }
  }
  // Decorative side equalizer bars
  gfx_rect(8,  60, 6, 18, COL_DCYAN);
  gfx_rect(16, 48, 6, 30, COL_CYAN);
  gfx_rect(106, 48, 6, 30, COL_CYAN);
  gfx_rect(114, 60, 6, 18, COL_DCYAN);
}

static void draw_player_hud_static(const char *short_name)
{
  gfx_rect(0, 88, 128, 40, COL_BLACK);
  gfx_hline(0, 88, 128, COL_CYAN);
  gfx_text(3, 91, COL_WHITE, COL_BLACK, short_name);
  gfx_text(74, 118, COL_LGRAY, COL_BLACK, "F1:P F2:Q");
}

static const char *dac_short_label(int mode)
{
  if (mode == DAC_MODE_4BIT)   return "4b";
  if (mode == DAC_MODE_PWM)    return "PW";
  return "SD";
}

static void draw_player_status(int vol, int paused, int loop_mode)
{
  gfx_rect(66, 90, 62, 9, COL_BLACK);
  display_set_cursor(67, 91);
  display_set_front_back_color(COL_YELLOW, COL_BLACK);
  printf("V%d", vol);
  display_set_cursor(81, 91);
  display_set_front_back_color(COL_CYAN, COL_BLACK);
  printf("%s", dac_short_label(hw_dsp_get_dac()));
  display_set_cursor(96, 91);
  if (paused) {
    display_set_front_back_color(COL_ORANGE, COL_BLACK);
    printf("||");
  } else {
    display_set_front_back_color(COL_GREEN, COL_BLACK);
    printf("> ");
  }
  display_set_cursor(112, 91);
  display_set_front_back_color(loop_mode ? COL_MAGENTA : COL_DCYAN, COL_BLACK);
  printf("%s", loop_mode ? "R1" : "SQ");
}

static void draw_vu_meter(int peak)
{
  // peak in 0..128 -> 120 px bar divided into green / yellow / red zones
  int w = (peak * 120) / 128;
  if (w > 120) w = 120;
  int g_end = w < 72 ? w : 72;
  int y_end = w < 102 ? w : 102;

  if (g_end > 0) {
    gfx_rect(4, 101, g_end, 5, COL_GREEN);
  }
  if (y_end > 72) {
    gfx_rect(4 + 72, 101, y_end - 72, 5, COL_YELLOW);
  }
  if (w > 102) {
    gfx_rect(4 + 102, 101, w - 102, 5, COL_RED);
  }
  if (w < 120) {
    gfx_rect(4 + w, 101, 120 - w, 5, COL_DGRAY);
  }

  // Mirror VU meter on 8 onboard LEDs
  int nleds = (peak + 8) >> 4; // 0..8
  if (nleds > 8) nleds = 8;
  *LEDS = (nleds == 0) ? 0 : ((1 << nleds) - 1);
}

static void draw_progress(unsigned int played_bytes, unsigned int total_bytes)
{
  int pct = 0;
  if (total_bytes > 0) {
    // Avoid 32-bit overflow on large files by scaling down by 256
    unsigned int num = played_bytes >> 8;
    unsigned int den = total_bytes  >> 8;
    if (den > 0) {
      pct = (int)((num * 120U) / den);
    }
  }
  gfx_bar(4, 109, 120, 5, pct, 120, COL_CYAN, COL_DGRAY);

  int cur_s = (int)(played_bytes / 8000U);
  int tot_s = (int)(total_bytes  / 8000U);
  int cm = cur_s / 60, cs = cur_s % 60;
  int tm = tot_s / 60, ts = tot_s % 60;
  if (cm > 99) cm = 99;
  if (tm > 99) tm = 99;

  gfx_rect(3, 117, 68, 9, COL_BLACK);
  display_set_cursor(3, 118);
  display_set_front_back_color(COL_CYAN, COL_BLACK);
  printf("%d:%d%d/%d:%d%d", cm, cs / 10, cs % 10, tm, ts / 10, ts % 10);
}

static int play_track(const TrackInfo *trk, SaveData *save, int *settings_dirty)
{
  char path[TRACK_NAME_LEN + 2];
  path[0] = '/';
  strncpy(path + 1, trk->name, TRACK_NAME_LEN);
  path[TRACK_NAME_LEN + 1] = '\0';

  FL_FILE *f = fl_fopen(path, "rb");
  if (f == NULL) {
    gfx_clear(COL_BLACK);
    gfx_text(10, 52, COL_RED, COL_BLACK, "Erreur ouverture!");
    pause(20000000);
    return ACT_STOP;
  }

  char short_name[15];
  format_short_name(trk->name, short_name, 13);

  // Load RGB332 cover or draw procedural vinyl art
  if (!storage_load_cover(trk->name)) {
    draw_vinyl_art(short_name);
  }
  draw_player_hud_static(short_name);

  int paused = 0;
  int action = ACT_NEXT;
  unsigned int played = 0;
  int ui_div = 0;
  int f1_long_consumed = 0;

  draw_player_status(save->volume, paused, save->loop_mode);
  draw_vu_meter(0);
  draw_progress(0, trk->size);
  input_wait_release(BTN_ALL);

  // Sync cleanly to a fresh hardware buffer
  volatile unsigned char *hw_addr = (volatile unsigned char *)(*AUDIO);
  while (hw_addr == (volatile unsigned char *)(*AUDIO)) { }

  while (1) {
    if (paused) {
      input_update();
      if (input_held(BTN_FIRE1) && !f1_long_consumed && input_held_ms(BTN_FIRE1) >= 450U) {
        f1_long_consumed = 1;
        int next_dac = (hw_dsp_get_dac() + 1) % 3;
        hw_dsp_apply(next_dac, hw_dsp_get_echo(), hw_dsp_get_pitch());
        draw_player_status(save->volume, paused, save->loop_mode);
      } else if (input_released(BTN_FIRE1)) {
        if (!f1_long_consumed) {
          paused = 0;
          draw_player_status(save->volume, paused, save->loop_mode);
          hw_addr = (volatile unsigned char *)(*AUDIO);
          while (hw_addr == (volatile unsigned char *)(*AUDIO)) { }
        }
        f1_long_consumed = 0;
      } else if (input_pressed(BTN_FIRE2)) {
        action = ACT_STOP;
        break;
      } else if (input_pressed(BTN_RIGHT)) {
        action = ACT_NEXT;
        break;
      } else if (input_pressed(BTN_LEFT)) {
        action = ACT_PREV;
        break;
      } else if (input_pressed(BTN_UP) && save->volume < 8) {
        ++save->volume;
        *settings_dirty = 1;
        draw_player_status(save->volume, paused, save->loop_mode);
      } else if (input_pressed(BTN_DOWN) && save->volume > 0) {
        --save->volume;
        *settings_dirty = 1;
        draw_player_status(save->volume, paused, save->loop_mode);
      }
      continue;
    }

    // 1. Read 512 bytes (64 ms of 8 kHz audio) from SD
    int sz = fl_fread(s_abuf, 1, 512, f);
    if (sz <= 0) {
      action = save->loop_mode ? ACT_REPEAT : ACT_NEXT;
      break;
    }
    played += (unsigned int)sz;

    // 2. DSP pass: compute peak amplitude + apply software volume + write byte-by-byte to *AUDIO
    hw_addr = (volatile unsigned char *)(*AUDIO);
    int vol = save->volume;
    int peak = 0;
    for (int i = 0; i < 512; ++i) {
      unsigned char s = (i < sz) ? s_abuf[i] : 128;
      int c = (int)s - 128;
      int a = c < 0 ? -c : c;
      if (a > peak) {
        peak = a;
      }
      unsigned char out_s;
      if (vol == 0) {
        out_s = 0;
      } else if (vol == 8) {
        out_s = s;
      } else {
        out_s = (unsigned char)(128 + ((c * vol) >> 3));
      }
      hw_addr[i] = out_s;
    }

    // 3. Update live VU meter & periodic progress bar (fast, well within 64 ms)
    draw_vu_meter(vol == 0 ? 0 : ((peak * vol) >> 3));
    ++ui_div;
    if ((ui_div & 3) == 0) {
      draw_progress(played, trk->size);
    }

    // 4. Poll buttons continuously during the remaining ~50 ms wait for buffer swap!
    //    Short FIRE1: Pause | Long FIRE1 (>=450 ms): Live A/B/C DAC switch (4b/PWM/Sigma-Delta)!
    int stop_now = 0;
    while (hw_addr == (volatile unsigned char *)(*AUDIO)) {
      input_update();
      if (input_pressed(BTN_FIRE2)) {
        action = ACT_STOP;
        stop_now = 1;
        break;
      }
      if (input_pressed(BTN_RIGHT)) {
        action = ACT_NEXT;
        stop_now = 1;
        break;
      }
      if (input_pressed(BTN_LEFT)) {
        action = ACT_PREV;
        stop_now = 1;
        break;
      }
      if (input_held(BTN_FIRE1) && !f1_long_consumed && input_held_ms(BTN_FIRE1) >= 450U) {
        f1_long_consumed = 1;
        int next_dac = (hw_dsp_get_dac() + 1) % 3;
        hw_dsp_apply(next_dac, hw_dsp_get_echo(), hw_dsp_get_pitch());
        draw_player_status(save->volume, paused, save->loop_mode);
      } else if (input_released(BTN_FIRE1)) {
        if (!f1_long_consumed) {
          paused = 1;
          player_clear_audio();
          draw_vu_meter(0);
          draw_player_status(save->volume, paused, save->loop_mode);
          break;
        }
        f1_long_consumed = 0;
      }
      if (input_pressed(BTN_UP) && save->volume < 8) {
        ++save->volume;
        *settings_dirty = 1;
        draw_player_status(save->volume, paused, save->loop_mode);
      } else if (input_pressed(BTN_DOWN) && save->volume > 0) {
        --save->volume;
        *settings_dirty = 1;
        draw_player_status(save->volume, paused, save->loop_mode);
      }
    }

    if (stop_now) {
      break;
    }
    if (sz < 512) {
      action = save->loop_mode ? ACT_REPEAT : ACT_NEXT;
      break;
    }
  }

  player_clear_audio();
  *LEDS = 0;
  fl_fclose(f);
  return action;
}

static void draw_browser_row(int idx, int row, int selected)
{
  int y = 20 + row * 13;
  unsigned char bg = selected ? COL_CYAN  : COL_BLACK;
  unsigned char fg = selected ? COL_BLACK : COL_WHITE;

  gfx_rect(2, y, 124, 12, bg);
  if (selected) {
    gfx_box(2, y, 124, 12, COL_WHITE);
  }

  char short_name[17];
  format_short_name(s_tracks[idx].name, short_name, 15);
  gfx_text(5, y + 2, fg, bg, short_name);

  // Duration M:SS on right
  int secs = (int)(s_tracks[idx].size / 8000U);
  int m = secs / 60;
  int s = secs % 60;
  if (m > 99) m = 99;
  display_set_cursor(96, y + 2);
  display_set_front_back_color(selected ? COL_DBLUE : COL_YELLOW, bg);
  printf("%d:%d%d", m, s / 10, s % 10);
}

static void draw_browser(int n_tracks, int selected, int scroll, const SaveData *save)
{
  gfx_clear(COL_BLACK);
  gfx_rect(0, 0, 128, 16, COL_DCYAN);
  display_set_cursor(4, 4);
  display_set_front_back_color(COL_WHITE, COL_DCYAN);
  printf("AUDIO (%d)", n_tracks);
  display_set_cursor(86, 4);
  display_set_front_back_color(COL_YELLOW, COL_DCYAN);
  printf("[%s]", save->loop_mode ? "REP" : "SEQ");

  for (int r = 0; r < VISIBLE_TRACKS && (scroll + r) < n_tracks; ++r) {
    draw_browser_row(scroll + r, r, (scroll + r) == selected);
  }

  gfx_rect(0, 102, 128, 26, COL_DARKBG);
  gfx_hline(0, 102, 128, COL_DCYAN);
  display_set_cursor(4, 105);
  display_set_front_back_color(COL_CYAN, COL_DARKBG);
  printf("Piste %d/%d   Vol:%d", selected + 1, n_tracks, save->volume);
  gfx_text(4, 116, COL_LGRAY, COL_DARKBG, "F1:Play L/R:Md F2:Q");
}

int run_audio_player(SaveData *save)
{
  input_wait_release(BTN_ALL);
  int settings_dirty = 0;

  while (1) {
    gfx_clear(COL_BLACK);
    gfx_rect(0, 0, 128, 16, COL_DCYAN);
    gfx_text(14, 4, COL_WHITE, COL_DCYAN, "LECTEUR AUDIO");
    gfx_text(12, 48, COL_CYAN, COL_BLACK, "Lecture carte SD...");

    int n_tracks = storage_scan_tracks(s_tracks, MAX_TRACKS);

    if (!storage_is_mounted() || n_tracks == 0) {
      gfx_clear(COL_BLACK);
      gfx_rect(0, 0, 128, 16, COL_DRED);
      gfx_text(14, 4, COL_WHITE, COL_DRED, "LECTEUR AUDIO");
      gfx_box(6, 28, 116, 56, COL_RED);
      if (!storage_is_mounted()) {
        gfx_text(14, 40, COL_YELLOW, COL_BLACK, "Carte SD absente");
        gfx_text(14, 54, COL_LGRAY,  COL_BLACK, "Inserez FAT32 SD");
      } else {
        gfx_text(12, 40, COL_YELLOW, COL_BLACK, "Aucun .raw trouve");
        gfx_text(12, 54, COL_LGRAY,  COL_BLACK, "Copiez *.raw /");
      }
      gfx_text(14, 100, COL_CYAN,  COL_BLACK, "FIRE1 : Reessayer");
      gfx_text(14, 112, COL_LGRAY, COL_BLACK, "FIRE2 : Menu");

      while (1) {
        input_update();
        if (input_pressed(BTN_FIRE1)) {
          snd_mid();
          input_wait_release(BTN_FIRE1);
          break; // retry
        }
        if (input_pressed(BTN_FIRE2)) {
          snd_low();
          input_wait_release(BTN_FIRE2);
          return settings_dirty;
        }
      }
      continue;
    }

    int selected = 0;
    int scroll   = 0;
    draw_browser(n_tracks, selected, scroll, save);

    while (1) {
      input_update();

      if (input_pressed(BTN_FIRE2)) {
        snd_low();
        input_wait_release(BTN_FIRE2);
        return settings_dirty;
      }

      if (input_pressed(BTN_DOWN)) {
        selected = (selected + 1) % n_tracks;
        if (selected < scroll) scroll = selected;
        if (selected >= scroll + VISIBLE_TRACKS) scroll = selected - VISIBLE_TRACKS + 1;
        snd_low();
        draw_browser(n_tracks, selected, scroll, save);
      } else if (input_pressed(BTN_UP)) {
        selected = (selected + n_tracks - 1) % n_tracks;
        if (selected < scroll) scroll = selected;
        if (selected >= scroll + VISIBLE_TRACKS) scroll = selected - VISIBLE_TRACKS + 1;
        snd_mid();
        draw_browser(n_tracks, selected, scroll, save);
      } else if (input_pressed(BTN_LEFT) || input_pressed(BTN_RIGHT)) {
        save->loop_mode = !save->loop_mode;
        settings_dirty = 1;
        snd_mid();
        draw_browser(n_tracks, selected, scroll, save);
      } else if (input_pressed(BTN_FIRE1)) {
        input_wait_release(BTN_FIRE1);
        // Play track chain (auto-next / prev / repeat)
        while (1) {
          int act = play_track(&s_tracks[selected], save, &settings_dirty);
          if (act == ACT_STOP) {
            break;
          } else if (act == ACT_NEXT) {
            selected = (selected + 1) % n_tracks;
          } else if (act == ACT_PREV) {
            selected = (selected + n_tracks - 1) % n_tracks;
          }
          // ACT_REPEAT keeps same selected index
          if (selected < scroll) scroll = selected;
          if (selected >= scroll + VISIBLE_TRACKS) scroll = selected - VISIBLE_TRACKS + 1;
        }
        draw_browser(n_tracks, selected, scroll, save);
      }
    }
  }
}
