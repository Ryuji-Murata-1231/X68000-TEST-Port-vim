/* Included immediately after os_unix.h, after feature selection. */
#include <fcntl.h>
#include <sys/time.h>
#include <utime.h>
#undef CHECK_INODE /* Human68k Newlib reports st_ino == 0 for every file. */
#undef SPECIAL_WILDCHAR
#undef FEAT_FILTERPIPE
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

int x68_timeout_expired(volatile sig_atomic_t *flag);
int x68_regexp_enter(volatile sig_atomic_t *flag);
void x68_regexp_leave(int charged);

#include <sys/stat.h>
int x68_stat(const char *name, struct stat *result);
#define stat(n,s) x68_stat((n),(s))
#undef mch_remove
int mch_remove(unsigned char *name);

FILE *x68_fopen(const char *name, const char *mode);

#define RE_X68_FILE 0x1000 /* private regexp compilation hint */

unsigned char *x68_path_hash_name(const unsigned char *name);

int x68_call_shell_with_io(unsigned char *command, unsigned char *input, unsigned char *output, int flags);

unsigned long x68_seed_ticks(void);
