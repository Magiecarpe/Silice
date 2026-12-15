// Full SD Wave Player: track browser, RGB332 covers, software volume, VU meter, pause/next/prev
#pragma once

#include "storage.h"

// Silence hardware audio double-buffer cleanly
void player_clear_audio(void);

// Run interactive track browser & audio player.
// Updates save->volume and save->loop_mode; returns 1 if settings changed.
int run_audio_player(SaveData *save);
