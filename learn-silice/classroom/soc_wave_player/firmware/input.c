// Non-blocking button input, hardware FX / audio DSP helpers, and HW/SW RNG
#include "input.h"

#define DEBOUNCE_CYCLES (20U * CYCLES_PER_MS)

static int          s_raw_prev     = 0;
static int          s_stable       = 0;
static int          s_pressed      = 0;
static int          s_released     = 0;
static unsigned int s_change_tm[7] = {0};
static unsigned int s_down_tm[7]   = {0};
static unsigned int s_rel_dur[7]   = {0};

static unsigned int s_rng_state    = 0xA341316CU;

// Hardware Video FX state
static int          s_fx_filter    = GFX_FILTER_RGB;
static int          s_fx_dim       = 0;
static int          s_fx_invert    = 0;
static int          s_shake_active = 0;
static int          s_shake_flash  = 0;
static unsigned int s_shake_start  = 0;
static unsigned int s_shake_dur_ms = 0;
static unsigned int s_shake_step   = 0;

// Hardware Audio DSP state (default: Sigma-Delta, Echo off, Pitch 1.0x)
static int          s_dac_mode     = DAC_MODE_SIGMAD;
static int          s_echo_en      = 0;
static int          s_pitch_idx    = 1; // 0=0.75x, 1=1.0x, 2=1.25x, 3=1.5x

static const int s_pitch_periods[4] = {
  PITCH_SLOW, PITCH_NORMAL, PITCH_FAST, PITCH_TURBO
};

static int mask_to_bit(int btn_mask)
{
  for (int i = 1; i < 7; ++i) {
    if (btn_mask & (1 << i)) {
      return i;
    }
  }
  return 0;
}

void rng_mix(unsigned int entropy)
{
  s_rng_state ^= entropy + 0x9E3779B9U;
  if (s_rng_state == 0) {
    s_rng_state = 0xA341316CU;
  }
}

unsigned int rng_next(void)
{
  // Prefer 32-bit hardware Galois LFSR when enabled and active in FPGA
  unsigned int hw = hw_rng_read();
  if (hw != 0) {
    return hw;
  }
  // Software xorshift32 fallback (used if FEAT_HW_RNG == 0 or ENABLE_HW_RNG == 0)
  unsigned int x = s_rng_state;
  x ^= x << 13;
  x ^= x >> 17;
  x ^= x << 5;
  if (x == 0) {
    x = 0x13579BDFU;
  }
  s_rng_state = x;
  return x;
}

int rng_range(int max_val)
{
  if (max_val <= 1) {
    return 0;
  }
  return (int)(rng_next() % (unsigned int)max_val);
}

static void fx_push_base(void)
{
  hw_gfx_fx(s_fx_filter, s_fx_invert, s_fx_dim, 0, 0);
}

void hw_fx_set_base(int filter, int dim, int invert)
{
  s_fx_filter = filter & 3;
  s_fx_dim    = dim & 3;
  s_fx_invert = invert & 1;
  s_shake_active = 0;
  fx_push_base();
}

int hw_fx_get_filter(void) { return s_fx_filter; }
int hw_fx_get_dim(void)    { return s_fx_dim; }
int hw_fx_get_invert(void) { return s_fx_invert; }

void hw_fx_shake(unsigned int duration_ms, int flash_invert)
{
  s_shake_active = 1;
  s_shake_flash  = flash_invert ? 1 : 0;
  s_shake_start  = rdcycle();
  s_shake_dur_ms = duration_ms;
  s_shake_step   = s_shake_start;
  hw_gfx_fx(s_fx_filter, s_fx_invert ^ s_shake_flash, s_fx_dim, 3, 125);
}

void hw_fx_clear_shake(void)
{
  if (s_shake_active) {
    s_shake_active = 0;
    fx_push_base();
  }
}

static void fx_update_shake(void)
{
  if (!s_shake_active) {
    return;
  }
  unsigned int now = rdcycle();
  unsigned int elapsed_ms = (unsigned int)(now - s_shake_start) / CYCLES_PER_MS;
  if (elapsed_ms >= s_shake_dur_ms) {
    s_shake_active = 0;
    fx_push_base();
    return;
  }
  if ((unsigned int)(now - s_shake_step) >= (30U * CYCLES_PER_MS)) {
    s_shake_step = now;
    // Small random +/- 3 px hardware scroll offset
    int sx = (int)(rng_next() & 7U) - 3;
    int sy = (int)((rng_next() >> 3) & 7U) - 3;
    int flash = (s_shake_flash && elapsed_ms < 80U) ? 1 : 0;
    hw_gfx_fx(s_fx_filter, s_fx_invert ^ flash, s_fx_dim, sx & 0x7F, sy & 0x7F);
  }
}

int hw_dsp_period_for_pitch(int pitch_idx)
{
  if (pitch_idx < 0) pitch_idx = 0;
  if (pitch_idx > 3) pitch_idx = 3;
  return s_pitch_periods[pitch_idx];
}

void hw_dsp_apply(int dac_mode, int echo_en, int pitch_idx)
{
  if (dac_mode < 0 || dac_mode > 2) dac_mode = DAC_MODE_SIGMAD;
  if (pitch_idx < 0) pitch_idx = 0;
  if (pitch_idx > 3) pitch_idx = 3;
  s_dac_mode  = dac_mode;
  s_echo_en   = echo_en ? 1 : 0;
  s_pitch_idx = pitch_idx;
  hw_audio_ctl(s_dac_mode, s_echo_en, s_pitch_periods[s_pitch_idx]);
}

int hw_dsp_get_dac(void)   { return s_dac_mode; }
int hw_dsp_get_echo(void)  { return s_echo_en; }
int hw_dsp_get_pitch(void) { return s_pitch_idx; }

void input_reset(void)
{
  unsigned int now = rdcycle();
  int raw = (*BUTTONS) & BTN_ALL;
  s_raw_prev = raw;
  s_stable   = raw;
  s_pressed  = 0;
  s_released = 0;
  for (int i = 0; i < 7; ++i) {
    s_change_tm[i] = now;
    s_down_tm[i]   = now;
    s_rel_dur[i]   = 0;
  }
}

void input_update(void)
{
  unsigned int now = rdcycle();
  int raw = (*BUTTONS) & BTN_ALL;
  s_pressed  = 0;
  s_released = 0;

  for (int i = 1; i < 7; ++i) {
    int bit = 1 << i;
    int r_now  = raw & bit;
    int r_prev = s_raw_prev & bit;
    if (r_now != r_prev) {
      s_change_tm[i] = now;
    } else if ((unsigned int)(now - s_change_tm[i]) >= DEBOUNCE_CYCLES) {
      int st = s_stable & bit;
      if (r_now != st) {
        if (r_now) {
          s_stable    |= bit;
          s_pressed   |= bit;
          s_down_tm[i] = now;
          rng_mix(now ^ (unsigned int)(i << 16));
        } else {
          s_stable   &= ~bit;
          s_released |= bit;
          s_rel_dur[i] = (unsigned int)(now - s_down_tm[i]) / CYCLES_PER_MS;
        }
      }
    }
  }
  s_raw_prev = raw;
  fx_update_shake();
}

int input_held(int mask)     { return (s_stable & mask) != 0; }
int input_pressed(int mask)  { return (s_pressed & mask) != 0; }
int input_released(int mask) { return (s_released & mask) != 0; }

unsigned int input_held_ms(int btn_mask)
{
  int i = mask_to_bit(btn_mask);
  if (i == 0 || !(s_stable & (1 << i))) {
    return 0;
  }
  return (unsigned int)(rdcycle() - s_down_tm[i]) / CYCLES_PER_MS;
}

unsigned int input_last_release_ms(int btn_mask)
{
  int i = mask_to_bit(btn_mask);
  return i ? s_rel_dur[i] : 0;
}

void input_wait_release(int mask)
{
  unsigned int start = rdcycle();
  while (1) {
    fx_update_shake();
    if (((*BUTTONS) & mask) != 0) {
      start = rdcycle();
    } else if ((unsigned int)(rdcycle() - start) >= (25U * CYCLES_PER_MS)) {
      break;
    }
  }
  input_reset();
}
