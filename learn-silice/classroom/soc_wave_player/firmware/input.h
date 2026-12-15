// Non-blocking button input, hardware FX / audio DSP helpers, and HW/SW RNG
#pragma once

#include "config.h"
#include "std.h"
#include "proj_config.h"
#include "hw_regs.h"

// 25 MHz FPGA clock (scaled down when compiled with -DSIM_FAST for Verilator)
#ifdef SIM_FAST
#define CYCLES_PER_MS 1000U
#else
#define CYCLES_PER_MS 25000U
#endif

// ULX3S button masks
#define BTN_FIRE1 (1 << 1)
#define BTN_FIRE2 (1 << 2)
#define BTN_UP    (1 << 3)
#define BTN_DOWN  (1 << 4)
#define BTN_LEFT  (1 << 5)
#define BTN_RIGHT (1 << 6)
#define BTN_ALL   (BTN_FIRE1 | BTN_FIRE2 | BTN_UP | BTN_DOWN | BTN_LEFT | BTN_RIGHT)

// Basic legacy-compatible sound FX helpers
static inline void snd_low(void)    { *SNDGEN = 1; }
static inline void snd_mid(void)    { *SNDGEN = 3; }
static inline void snd_jingle(void) { *SNDGEN = 2; }

// Non-blocking time helpers (wrap-safe)
static inline unsigned int time_now(void) { return rdcycle(); }

static inline int time_elapsed_ms(unsigned int start, unsigned int ms)
{
  return (unsigned int)(rdcycle() - start) >= (ms * CYCLES_PER_MS);
}

// Button state machine (also advances hardware screen-shake FX)
void input_reset(void);
void input_update(void);
int  input_held(int mask);
int  input_pressed(int mask);
int  input_released(int mask);
unsigned int input_held_ms(int btn_mask);
unsigned int input_last_release_ms(int btn_mask);
void input_wait_release(int mask);

// Hardware / Software RNG (uses *HWRNG LFSR when enabled, automatic SW fallback)
void         rng_mix(unsigned int entropy);
unsigned int rng_next(void);
int          rng_range(int max_val);

// Hardware Video FX controller (*GFX_FX)
void hw_fx_set_base(int filter, int dim, int invert);
int  hw_fx_get_filter(void);
int  hw_fx_get_dim(void);
int  hw_fx_get_invert(void);
void hw_fx_shake(unsigned int duration_ms, int flash_invert);
void hw_fx_clear_shake(void);

// Hardware Audio DSP state (*AUDIO_CTL)
void hw_dsp_apply(int dac_mode, int echo_en, int pitch_idx);
int  hw_dsp_get_dac(void);
int  hw_dsp_get_echo(void);
int  hw_dsp_get_pitch(void);
int  hw_dsp_period_for_pitch(int pitch_idx);
