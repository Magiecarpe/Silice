// Interactive Hardware Lab: live control of FPGA Audio DSP, Synth, Video FX & HW LFSR
#include "hw_lab.h"
#include "gfx.h"
#include "input.h"
#include "display.h"
#include "printf.h"

#define LAB_ROWS 7

static const char *s_dac_names[3]    = { "4-bit", "PWM", "SigmaD" };
static const char *s_pitch_names[4]  = { "0.75x", "1.00x", "1.25x", "1.50x" };
static const char *s_filter_names[4] = { "RGB332", "Gris", "Sepia", "GameBoy" };
static const char *s_dim_names[4]    = { "100%", "50%", "25%", "12%" };

static void draw_lab_row(int row, int selected, unsigned int last_rng)
{
  int y = 18 + row * 12;
  unsigned char bg = selected ? COL_CYAN  : COL_BLACK;
  unsigned char fg = selected ? COL_BLACK : COL_WHITE;
  unsigned char vf = selected ? COL_DBLUE : COL_YELLOW;

  gfx_rect(2, y, 124, 11, bg);
  if (selected) {
    gfx_box(2, y, 124, 11, COL_WHITE);
  }

  display_set_cursor(5, y + 2);
  display_set_front_back_color(fg, bg);
  if (row == 0) {
    printf("DAC Mode");
    display_set_cursor(74, y + 2);
    display_set_front_back_color(vf, bg);
    printf("%s", s_dac_names[hw_dsp_get_dac()]);
  } else if (row == 1) {
    printf("Echo 64ms");
    display_set_cursor(74, y + 2);
    display_set_front_back_color(vf, bg);
    printf("%s", hw_dsp_get_echo() ? "ON" : "OFF");
  } else if (row == 2) {
    printf("Pitch HW");
    display_set_cursor(74, y + 2);
    display_set_front_back_color(vf, bg);
    printf("%s", s_pitch_names[hw_dsp_get_pitch()]);
  } else if (row == 3) {
    printf("Filtre");
    display_set_cursor(74, y + 2);
    display_set_front_back_color(vf, bg);
    printf("%s", s_filter_names[hw_fx_get_filter()]);
  } else if (row == 4) {
    printf("Lum/Inv");
    display_set_cursor(70, y + 2);
    display_set_front_back_color(vf, bg);
    printf("%s %s", s_dim_names[hw_fx_get_dim()], hw_fx_get_invert() ? "INV" : "NRM");
  } else if (row == 5) {
    printf("Synth/Shk");
    display_set_cursor(68, y + 2);
    display_set_front_back_color(vf, bg);
    printf("L/F1/R");
  } else {
    printf("HWRNG");
    display_set_cursor(56, y + 2);
    display_set_front_back_color(last_rng ? vf : COL_ORANGE, bg);
    printf("%x", last_rng);
  }
}

void run_hw_lab(void)
{
  input_wait_release(BTN_ALL);
  gfx_clear(COL_BLACK);
  *LEDS = 0;

  gfx_rect(0, 0, 128, 15, COL_MAGENTA);
  gfx_text(14, 4, COL_WHITE, COL_MAGENTA, "LABO MATERIEL");

  // Mini color swatch strip above footer to see filter effects clearly
  gfx_rect(4,  104, 24, 5, COL_RED);
  gfx_rect(28, 104, 24, 5, COL_GREEN);
  gfx_rect(52, 104, 24, 5, COL_BLUE);
  gfx_rect(76, 104, 24, 5, COL_YELLOW);
  gfx_rect(100,104, 24, 5, COL_CYAN);

  gfx_rect(0, 111, 128, 17, COL_DARKBG);
  gfx_hline(0, 111, 128, COL_MAGENTA);
  gfx_text(3, 116, COL_LGRAY, COL_DARKBG, "L/R:Val F1:Test F2:Q");

  int sel = 0;
  unsigned int last_rng = hw_rng_read();
  unsigned int rng_tm = time_now();

  for (int r = 0; r < LAB_ROWS; ++r) {
    draw_lab_row(r, r == sel, last_rng);
  }

  while (1) {
    input_update();

    if (input_pressed(BTN_FIRE2)) {
      snd_low();
      hw_fx_clear_shake();
      input_wait_release(BTN_FIRE2);
      return;
    }

    if (input_pressed(BTN_DOWN)) {
      int old = sel;
      sel = (sel + 1) % LAB_ROWS;
      draw_lab_row(old, 0, last_rng);
      draw_lab_row(sel, 1, last_rng);
      snd_low();
    } else if (input_pressed(BTN_UP)) {
      int old = sel;
      sel = (sel + LAB_ROWS - 1) % LAB_ROWS;
      draw_lab_row(old, 0, last_rng);
      draw_lab_row(sel, 1, last_rng);
      snd_mid();
    } else if (input_pressed(BTN_LEFT) || input_pressed(BTN_RIGHT) || input_pressed(BTN_FIRE1)) {
      int dir = input_pressed(BTN_LEFT) ? -1 : 1;
      int is_f1 = input_pressed(BTN_FIRE1);

      if (sel == 0) {
        int m = (hw_dsp_get_dac() + (dir < 0 ? 2 : 1)) % 3;
        hw_dsp_apply(m, hw_dsp_get_echo(), hw_dsp_get_pitch());
        hw_synth_play(440, 18, SYNTH_WAVE_CHIME, SYNTH_PAN_CENTER, 1);
      } else if (sel == 1) {
        hw_dsp_apply(hw_dsp_get_dac(), !hw_dsp_get_echo(), hw_dsp_get_pitch());
        snd_mid();
      } else if (sel == 2) {
        int p = (hw_dsp_get_pitch() + (dir < 0 ? 3 : 1)) % 4;
        hw_dsp_apply(hw_dsp_get_dac(), hw_dsp_get_echo(), p);
        snd_mid();
      } else if (sel == 3) {
        int f = (hw_fx_get_filter() + (dir < 0 ? 3 : 1)) % 4;
        hw_fx_set_base(f, hw_fx_get_dim(), hw_fx_get_invert());
        snd_mid();
      } else if (sel == 4) {
        if (is_f1) {
          hw_fx_set_base(hw_fx_get_filter(), hw_fx_get_dim(), !hw_fx_get_invert());
        } else {
          int d = (hw_fx_get_dim() + (dir < 0 ? 3 : 1)) % 4;
          hw_fx_set_base(hw_fx_get_filter(), d, hw_fx_get_invert());
        }
        snd_mid();
      } else if (sel == 5) {
        if (is_f1) {
          // LFSR white-noise explosion + hardware screen-shake + flash!
          hw_synth_noise(1600, 42, SYNTH_PAN_CENTER, 1);
          hw_fx_shake(320, 1);
        } else if (dir < 0) {
          // Left ear stereo test
          hw_synth_play(440, 22, SYNTH_WAVE_SQUARE, SYNTH_PAN_LEFT, 1);
        } else {
          // Right ear stereo test
          hw_synth_play(659, 22, SYNTH_WAVE_SQUARE, SYNTH_PAN_RIGHT, 1);
        }
      } else if (sel == 6) {
        last_rng = hw_rng_read();
        *LEDS = (unsigned char)(last_rng & 0xFFU);
        snd_mid();
      }
      draw_lab_row(sel, 1, last_rng);
    }

    // Live refresh of *HWRNG every 150 ms
    if (time_elapsed_ms(rng_tm, 150U)) {
      rng_tm = time_now();
      last_rng = hw_rng_read();
      draw_lab_row(6, sel == 6, last_rng);
    }
  }
}
