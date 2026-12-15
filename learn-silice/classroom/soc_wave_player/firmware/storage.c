// SD card FAT32 storage: track scanning, RGB332 cover loading, and /save.dat persistence
#include "storage.h"
#include "config.h"
#include "std.h"
#include "display.h"
#include "sdcard.h"
#include "fat_io_lib/src/fat_filelib.h"

static int s_mounted = 0;
static unsigned char s_io_buf[512];

static char to_lower_c(char c)
{
  if (c >= 'A' && c <= 'Z') {
    return (char)(c - 'A' + 'a');
  }
  return c;
}

static int str_eq_ci(const char *a, const char *b)
{
  while (*a && *b) {
    if (to_lower_c(*a) != to_lower_c(*b)) {
      return 0;
    }
    ++a;
    ++b;
  }
  return (*a == '\0' && *b == '\0');
}

static int ends_with_ci(const char *str, const char *suffix)
{
  size_t ls = strlen(str);
  size_t lf = strlen(suffix);
  if (ls < lf) {
    return 0;
  }
  return str_eq_ci(str + (ls - lf), suffix);
}

int storage_mount(void)
{
  if (s_mounted) {
    return 1;
  }
  sdcard_init();
  fl_init();
  for (int tries = 0; tries < 12; ++tries) {
    if (fl_attach_media(sdcard_readsector, sdcard_writesector) == FAT_INIT_OK) {
      s_mounted = 1;
      return 1;
    }
  }
  return 0;
}

int storage_is_mounted(void)
{
  return s_mounted;
}

int storage_scan_tracks(TrackInfo *out, int max_tracks)
{
  if (!s_mounted && !storage_mount()) {
    return 0;
  }
  int count = 0;
  FL_DIR dirstat;
  if (fl_opendir("/", &dirstat)) {
    struct fs_dir_ent dirent;
    while (fl_readdir(&dirstat, &dirent) == 0 && count < max_tracks) {
      if (dirent.is_dir) continue;
      if (dirent.filename[0] == '.') continue;
      if (!ends_with_ci(dirent.filename, ".raw")) continue;
      if (str_eq_ci(dirent.filename, "img.raw")) continue;

      strncpy(out[count].name, dirent.filename, TRACK_NAME_LEN - 1);
      out[count].name[TRACK_NAME_LEN - 1] = '\0';
      out[count].size = dirent.size;
      ++count;
    }
    fl_closedir(&dirstat);
  }
  return count;
}

int storage_stats(unsigned int *total_bytes)
{
  unsigned int bytes = 0;
  int count = 0;
  if (s_mounted) {
    FL_DIR dirstat;
    if (fl_opendir("/", &dirstat)) {
      struct fs_dir_ent dirent;
      while (fl_readdir(&dirstat, &dirent) == 0) {
        if (!dirent.is_dir && dirent.filename[0] != '.') {
          ++count;
          bytes += dirent.size;
        }
      }
      fl_closedir(&dirstat);
    }
  }
  if (total_bytes) {
    *total_bytes = bytes;
  }
  return count;
}

int storage_load_cover(const char *track_name)
{
  if (!s_mounted) {
    return 0;
  }
  char path[TRACK_NAME_LEN + 8];
  path[0] = '/';
  path[1] = '\0';
  strncpy(path + 1, track_name, TRACK_NAME_LEN - 1);
  path[TRACK_NAME_LEN] = '\0';
  strcat(path, ".img");

  FL_FILE *f = fl_fopen(path, "rb");
  if (f == NULL) {
    return 0;
  }

  volatile unsigned char *fb = display_framebuffer();
  int offset = 0;
  while (offset < 128 * 128) {
    int n = fl_fread(s_io_buf, 1, 512, f);
    if (n <= 0) {
      break;
    }
    for (int i = 0; i < n && (offset + i) < 128 * 128; ++i) {
      fb[offset + i] = s_io_buf[i];
    }
    offset += n;
  }
  fl_fclose(f);
  return 1;
}

void storage_init_defaults(SaveData *data)
{
  data->magic          = SAVE_MAGIC;
  data->best_snake     = 0;
  data->best_mines_sec = 0;
  data->best_dvd       = 0;
  data->volume         = 8;
  data->loop_mode      = 0;
}

int storage_load_config(SaveData *data)
{
  if (!s_mounted) {
    return 0;
  }
  FL_FILE *f = fl_fopen("/config.txt", "rb");
  if (f == NULL) {
    return 0;
  }
  int n = fl_fread(s_io_buf, 1, sizeof(s_io_buf) - 1, f);
  fl_fclose(f);
  if (n <= 0) {
    return 0;
  }
  s_io_buf[n] = '\0';

  // Simple line parser for VOL=0..8 and LOOP=0..1
  int parsed = 0;
  char *p = (char *)s_io_buf;
  while (*p) {
    while (*p == ' ' || *p == '\r' || *p == '\n' || *p == '\t') ++p;
    if (!*p) break;
    if (strncmp(p, "VOL=", 4) == 0 && p[4] >= '0' && p[4] <= '8') {
      data->volume = p[4] - '0';
      parsed = 1;
    } else if (strncmp(p, "LOOP=", 5) == 0 && (p[5] == '0' || p[5] == '1')) {
      data->loop_mode = p[5] - '0';
      parsed = 1;
    }
    while (*p && *p != '\n') ++p;
  }
  return parsed;
}

int storage_write_save(const SaveData *data)
{
  // Note: sdcard_writesector() in sdcard.c is currently a read-only stub.
  // Keep data in RAM for the session without dirtying fat_io_lib write cache.
  (void)data;
  return 0;
}
