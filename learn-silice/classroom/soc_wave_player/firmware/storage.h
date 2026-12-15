// SD card FAT32 storage: track scanning, RGB332 cover loading, and /save.dat persistence
#pragma once

#define MAX_TRACKS     24
#define TRACK_NAME_LEN 32
#define SAVE_MAGIC     0x554C5831U // "ULX1"

typedef struct {
  char         name[TRACK_NAME_LEN];
  unsigned int size;
} TrackInfo;

typedef struct {
  unsigned int magic;
  int          best_snake;
  int          best_mines_sec;
  int          best_dvd;
  int          volume;     // 0..8 (default 8)
  int          loop_mode;  // 0 = sequence, 1 = repeat one
} SaveData;

// Mount SD card with bounded retries (non-blocking if no card inserted).
// Returns 1 if mounted, 0 otherwise.
int storage_mount(void);
int storage_is_mounted(void);

// Scan root "/" for .raw audio tracks (excludes img.raw and .img covers).
int storage_scan_tracks(TrackInfo *out, int max_tracks);

// Count all non-directory files on "/" and sum their byte sizes.
int storage_stats(unsigned int *total_bytes);

// Load /<track_name>.img (128x128 RGB332) into hardware framebuffer.
// Returns 1 if loaded, 0 if not found.
int storage_load_cover(const char *track_name);

// Load defaults or optional /config.txt from SD (read-only safe: VOL=0..8, LOOP=0..1).
void storage_init_defaults(SaveData *data);
int  storage_load_config(SaveData *data);
int  storage_write_save(const SaveData *data);
