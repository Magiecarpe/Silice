// Memory-Mapped I/O registers for extended hardware coprocessors in final.si
#pragma once

#include "config.h"
#include "proj_config.h"

// Extended MMIO addresses (word-aligned bits 8, 9, 10 -> zero conflict with config.c)
#define HW_AUDIO_CTL ((volatile unsigned int *)0x10400) // bit 8 : DAC mode, echo, pitch
#define HW_GFX_FX    ((volatile unsigned int *)0x10800) // bit 9 : filter, invert, dim, shake
#define HW_RNG_REG   ((volatile unsigned int *)0x11000) // bit 10: 32-bit hardware Galois LFSR

// -----------------------------------------------------------------------------
// 1. Hardware Audio DSP (*AUDIO_CTL @ 0x10400)
// -----------------------------------------------------------------------------
#define DAC_MODE_4BIT   0   // 4-bit passthrough (Step 5)
#define DAC_MODE_PWM    1   // 8-bit PWM at 97.6 kHz (Step 6)
#define DAC_MODE_SIGMAD 2   // 1st-order 4-bit Sigma-Delta at 25 MHz

// Preset sample-rate reload periods (25 MHz / rate - 1)
#define PITCH_SLOW      4166 // 0.75x (6 kHz)
#define PITCH_NORMAL    3124 // 1.00x (8 kHz)
#define PITCH_FAST      2499 // 1.25x (10 kHz)
#define PITCH_TURBO     2082 // 1.50x (12 kHz)

static inline void hw_audio_ctl(int dac_mode, int echo_en, int period)
{
#if ENABLE_HW_AUDIO_DSP
  unsigned int v = ((unsigned int)(dac_mode & 3))
                 | (((unsigned int)(echo_en & 1)) << 2)
                 | (((unsigned int)(period & 0x3FFF)) << 4);
  *HW_AUDIO_CTL = v;
#else
  (void)dac_mode; (void)echo_en; (void)period;
#endif
}

// -----------------------------------------------------------------------------
// 2. Hardware Video FX (*GFX_FX @ 0x10800)
// -----------------------------------------------------------------------------
#define GFX_FILTER_RGB     0  // Normal RGB332
#define GFX_FILTER_GRAY    1  // Hardware luma grayscale
#define GFX_FILTER_SEPIA   2  // Retro sepia
#define GFX_FILTER_GAMEBOY 3  // GameBoy green

static inline void hw_gfx_fx(int filter, int invert, int dim, int shake_x, int shake_y)
{
#if ENABLE_HW_GFX_FX
  unsigned int v = ((unsigned int)(filter  & 3))
                 | (((unsigned int)(invert  & 1)) << 2)
                 | (((unsigned int)(dim     & 3)) << 3)
                 | (((unsigned int)(shake_x & 0x7F)) << 5)
                 | (((unsigned int)(shake_y & 0x7F)) << 12);
  *HW_GFX_FX = v;
#else
  (void)filter; (void)invert; (void)dim; (void)shake_x; (void)shake_y;
#endif
}

// -----------------------------------------------------------------------------
// 3. Hardware Synthesizer (*SNDGEN @ 0x10200, full mode bit 31 = 1)
// -----------------------------------------------------------------------------
#define SYNTH_WAVE_SQUARE  0
#define SYNTH_WAVE_CHIME   1  // +1 octave halfway
#define SYNTH_WAVE_NOISE   2  // 16-bit LFSR white noise (explosions!)
#define SYNTH_WAVE_DROP    3  // Downward pitch sweep (laser / game over)

#define SYNTH_PAN_CENTER   0
#define SYNTH_PAN_LEFT     1
#define SYNTH_PAN_RIGHT    2

static inline void hw_synth_play(int freq_hz, int dur_10ms, int wave, int pan, int fade)
{
#if ENABLE_HW_SYNTH
  int hp = (freq_hz > 191) ? (12500000 / freq_hz) : 65000;
  unsigned int cmd = 0x80000000U
                   | ((unsigned int)(hp       & 0xFFFF))
                   | (((unsigned int)(dur_10ms & 0xFF)) << 16)
                   | (((unsigned int)(wave     & 3))    << 24)
                   | (((unsigned int)(pan      & 3))    << 26)
                   | (((unsigned int)(fade     & 1))    << 28);
  *SNDGEN = (int)cmd;
#else
  (void)freq_hz; (void)dur_10ms; (void)pan; (void)fade;
  *SNDGEN = (wave == SYNTH_WAVE_CHIME) ? 2 : (wave == SYNTH_WAVE_NOISE ? 1 : 3);
#endif
}

// Raw half-period version (useful for LFSR noise grit without dividing)
static inline void hw_synth_noise(int grit_cycles, int dur_10ms, int pan, int fade)
{
#if ENABLE_HW_SYNTH
  unsigned int cmd = 0x80000000U
                   | ((unsigned int)(grit_cycles & 0xFFFF))
                   | (((unsigned int)(dur_10ms    & 0xFF)) << 16)
                   | (((unsigned int)SYNTH_WAVE_NOISE)     << 24)
                   | (((unsigned int)(pan         & 3))    << 26)
                   | (((unsigned int)(fade        & 1))    << 28);
  *SNDGEN = (int)cmd;
#else
  (void)grit_cycles; (void)dur_10ms; (void)pan; (void)fade;
  *SNDGEN = 1;
#endif
}

// -----------------------------------------------------------------------------
// 4. Hardware RNG (*HWRNG @ 0x11000)
// -----------------------------------------------------------------------------
static inline unsigned int hw_rng_read(void)
{
#if ENABLE_HW_RNG
  return *HW_RNG_REG;
#else
  return 0;
#endif
}
