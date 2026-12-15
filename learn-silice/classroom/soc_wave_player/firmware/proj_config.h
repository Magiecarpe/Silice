// =============================================================================
// SOFTWARE FEATURE FLAGS  (1 = ENABLED, 0 = DISABLED)
// Flip any flag to 0 here (or override via -DENABLE_...=0 on the command line)
// to quickly isolate or disable a module / hardware feature while testing.
// =============================================================================
#pragma once

// --- Application modules (Main Menu entries) ---
#ifndef ENABLE_AUDIO_PLAYER
#define ENABLE_AUDIO_PLAYER 1   // SD FAT32 wave player + covers + VU meter
#endif
#ifndef ENABLE_GAME_SNAKE
#define ENABLE_GAME_SNAKE   1   // Snake arcade game (16x15)
#endif
#ifndef ENABLE_GAME_MINES
#define ENABLE_GAME_MINES   1   // Minesweeper (12x11, BFS flood-fill)
#endif
#ifndef ENABLE_GAME_DVD
#define ENABLE_GAME_DVD     1   // DVD Bounce demo
#endif
#ifndef ENABLE_HW_LAB
#define ENABLE_HW_LAB       1   // Interactive Hardware Lab (DAC, Synth, GFX FX, RNG)
#endif
#ifndef ENABLE_SYSTEM_TEST
#define ENABLE_SYSTEM_TEST  1   // Live buttons, RGB332 palette, LEDs, SD stats
#endif

// --- Hardware coprocessor usage (match flags in final.si) ---
// Note: Even if a hardware flag is 0 in final.si, keeping these at 1 is safe
// (writes to disabled MMIO addresses are ignored, and HWRNG falls back to SW).
#ifndef ENABLE_HW_AUDIO_DSP
#define ENABLE_HW_AUDIO_DSP 1   // Use *AUDIO_CTL (4b / PWM / Sigma-Delta, Echo, Pitch)
#endif
#ifndef ENABLE_HW_SYNTH
#define ENABLE_HW_SYNTH     1   // Use full *SNDGEN synth commands (NCO, LFSR noise, pan, fade)
#endif
#ifndef ENABLE_HW_GFX_FX
#define ENABLE_HW_GFX_FX    1   // Use *GFX_FX (screen-shake, filters, invert flash, dim)
#endif
#ifndef ENABLE_HW_RNG
#define ENABLE_HW_RNG       1   // Read *HWRNG hardware LFSR (with automatic SW fallback)
#endif
