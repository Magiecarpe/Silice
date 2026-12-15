// Minesweeper (Demineur) 12x11 grid on 128x128 RGB332 OLED
// Features: first-click safe, iterative BFS flood-fill, chord reveal, short/long FIRE2
#pragma once

// Returns best win time in seconds (0 if never won)
int run_game_mines(int best_time_sec);
