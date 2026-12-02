// @sylefeb 2022-01-10
// MIT license, see LICENSE_MIT in Silice repo root
// https://github.com/sylefeb/Silice/

#include "config.h"
#include "std.h"
#include "oled.h"
#include "display.h"
#include "printf.h"
#include "sdcard.h"

// include the fat32 library
#include "fat_io_lib/src/fat_filelib.h"

#define MAX_FILES 14
#define MAX_NAME_LEN 32

char files[MAX_FILES][MAX_NAME_LEN];
int n_files = 0;

void main()
{
  // turn LEDs off
  *LEDS = 0;
  // install putchar handler for printf
  f_putchar = display_putchar;
  // init screen
  oled_init();
  oled_fullscreen();
  oled_clear(0);
  display_set_cursor(0,0);
  display_set_front_back_color(0,255);
  printf("    ===== files =====    \n\n");
  display_refresh();
  // init sdcard
  sdcard_init();
  // initialise File IO Library
  fl_init();
  *LEDS = 0xDB;
  int iter = 0;
  // attach media access functions to library
  while (fl_attach_media(sdcard_readsector, sdcard_writesector) != FAT_INIT_OK) {
    // keep trying, we need this
    *LEDS = ++iter;
  }
  *LEDS = 0x81;
  // header
  display_refresh();
  display_set_front_back_color(255,0);
  // list files (see fl_listdirectory if at_io_lib/src/fat_filelib.c)
  const char *path = "/";
  FL_DIR dirstat;
  // FL_LOCK(&_fs);
  if (fl_opendir(path, &dirstat)) {
    struct fs_dir_ent dirent;
    while (fl_readdir(&dirstat, &dirent) == 0) {
      if (!dirent.is_dir && n_files < MAX_FILES) {
        // print file name
        strncpy(files[n_files], dirent.filename, MAX_NAME_LEN - 1);
        files[n_files][MAX_NAME_LEN - 1] = '\0';
        ++n_files;
        //printf("%s [%d bytes]\n", dirent.filename, dirent.size);
      }
    }
    fl_closedir(&dirstat);
  }
  // FL_UNLOCK(&_fs);
  if (n_files == 0) {
    printf("no files found.\n");
      display_refresh();
      return;
  }

  int selected = 0;
  int pulse = 0;

  while (1) {
    display_set_cursor(0, 0);

    display_set_front_back_color((pulse + 127) & 255, pulse);
    pulse += 7;
    printf("    ===== files =====    \n\n");

    for (int i = 0; i < n_files; ++i) {
      if (i == selected) {
        display_set_front_back_color(0, 255);
      } else {
        display_set_front_back_color(255, 0);
      }
      printf("%d> %s\n", i, files[i]);
    }
    display_refresh();

    if (*BUTTONS & (1 << 3)) {
      ++selected;
    }
    if (*BUTTONS & (1 << 4)) {
      --selected;
    }
    if (selected < 0) {
      selected = n_files - 1;
    }
    if (selected >= n_files) {
      selected = 0;
    }
  }

}
