/* Included immediately after os_unix.h, after feature selection. */
#include <fcntl.h>
#include <sys/time.h>
#include <utime.h>
#undef CHECK_INODE /* Human68k Newlib reports st_ino == 0 for every file. */
#undef SPECIAL_WILDCHAR
#undef FEAT_PRINTER
#undef FEAT_POSTSCRIPT
#undef FEAT_MOUSE_XTERM
#undef FEAT_MOUSE_NET
#undef FEAT_MOUSE_DEC
#undef FEAT_MOUSE_URXVT
#undef FEAT_MOUSE_PTERM
#define CASE_INSENSITIVE_FILENAME
#define BACKSLASH_IN_FILENAME
#define USE_FNAME_CASE
#define BINARY_FILE_IO
#define USE_CRNL

void slash_adjust(unsigned char *p);

#ifndef O_BINARY
#define O_BINARY 0x10000
#endif
#undef HAVE_ACL
#undef FEAT_TERMGUICOLORS
