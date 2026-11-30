/* Human68k console and filesystem backend for upstream Vim.
 * Distributed under the Vim license (see upstream LICENSE).
 */
#include "vim.h"
#include <x68k/dos.h>
#include <x68k/iocs.h>
#include <sys/time.h>

/* Override the Newlib default 32 KiB stack for recursive Vim operations. */
int _stack_size = 256 * 1024;
extern char *_SSTA;
int mch_stackcheck(char *p) { return p >= _SSTA + 16 * 1024; }

static int saved_break = -1;
static int saved_stdin = -1;
static unsigned long ticks(void)
{
    struct iocs_time t = _iocs_ontime();
    return (unsigned long)t.sec; /* IOCS counts centiseconds since boot. */
}
static void restore_console(void)
{
    if (saved_break >= 0) { _dos_breakck(saved_break); saved_break = -1; }
    if (saved_stdin >= 0) { _dos_ioctrlst(0, saved_stdin); saved_stdin = -1; }
}
sighandler_T mch_signal(int sig, sighandler_T fn) { return signal(sig, fn); }
int mch_chdir(char *p) { return chdir(p); }
void mch_write(char_u *s, int len)
{
    while (len > 0) {
        int n = _dos_write(1, (const char *)s, len);
        if (n <= 0) break;
        s += n; len -= n;
    }
}
static int wait_chars(long ms, int *interrupted UNUSED, int ignore UNUSED)
{
    unsigned long start = ticks();
    do {
        if (input_available()) return TRUE;
        if (isatty(0)) {
            if (_dos_keysns()) {
                char_u c = (char_u)_dos_getc();
                add_to_input_buf_csi(&c, 1);
                return TRUE;
            }
        } else {
            /* Redirected input is finite: never spin on EOF. */
            char_u c;
            int n = read(0, &c, 1);
            if (n == 1) { add_to_input_buf_csi(&c, 1); return TRUE; }
            if (ms < 0) mch_exit(1);
            return FALSE;
        }
        if (ms == 0) break;
    } while (ms < 0 || (unsigned long)(ticks() - start) < (unsigned long)((ms + 9) / 10));
    return FALSE;
}
int mch_inchar(char_u *buf, int len, long ms, int change)
{ return inchar_loop(buf, len, ms, change, wait_chars, NULL); }
int mch_char_avail(void) { return wait_chars(0, NULL, FALSE); }
int mch_check_messages(void) { return mch_char_avail(); }
long_u mch_total_mem(int special UNUSED) { return 8 * 1024; }
void mch_delay(long ms, int flags)
{
    unsigned long start = ticks();
    while ((unsigned long)(ticks() - start) < (unsigned long)((ms + 9) / 10))
        if (!(flags & MCH_DELAY_IGNOREINPUT) && mch_char_avail()) break;
}
void mch_suspend(void) { emsg("Suspend is unavailable on Human68k"); }
void mch_early_init(void) { }
void mch_init(void)
{
    if (isatty(0)) {
        saved_stdin = _dos_ioctrlgt(0);
        _dos_ioctrlst(0, saved_stdin | 0x20); /* binary console input */
        saved_break = _dos_breakck(-1);
        _dos_breakck(0);
        atexit(restore_console);
    }
    setenv("TERM", "x68k", 1);
}
void set_sigwinch_handler(void) { }
void reset_signals(void) { }
int vim_handle_signal(int sig UNUSED) { return FALSE; }
int mch_check_win(int argc UNUSED, char **argv UNUSED) { return OK; }
int mch_input_isatty(void) { return isatty(0); }
void ex_xrestore(exarg_T *eap UNUSED) { }
int mch_can_restore_title(void) { return FALSE; }
int mch_can_restore_icon(void) { return FALSE; }
void mch_settitle(char_u *t UNUSED, char_u *i UNUSED) { }
void mch_restore_title(int w UNUSED) { }
int vim_is_xterm(char_u *n UNUSED) { return FALSE; }
int use_xterm_like_mouse(char_u *n UNUSED) { return FALSE; }
int use_xterm_mouse(void) { return FALSE; }
int vim_is_iris(char_u *n UNUSED) { return FALSE; }
int vim_is_vt300(char_u *n UNUSED) { return FALSE; }
int mch_get_user_name(char_u *s, int len) { vim_strncpy(s,(char_u *)"human68k",len-1); return OK; }
int mch_get_uname(uid_t uid UNUSED, char_u *s, int len) { return mch_get_user_name(s,len); }
void mch_get_host_name(char_u *s, int len) { vim_strncpy(s,(char_u *)"x68000",len-1); }
long mch_get_pid(void) { return getpid(); }
int mch_process_running(long p UNUSED) { return FALSE; }
int mch_dirname(char_u *s, int len) { return getcwd((char *)s,len) ? OK : FAIL; }
int mch_isFullName(char_u *p)
{ return vim_ispathsep(*p) || (ASCII_ISALPHA(p[0]) && p[1] == ':' && vim_ispathsep(p[2])); }
int mch_FullName(char_u *name, char_u *buf, int len, int force UNUSED)
{
    char cwd[MAXPATHL];
    char *path = (char *)name;
    if (vim_ispathsep(*name)) {
        if (!getcwd(cwd,sizeof cwd)) return FAIL;
        if (snprintf((char *)buf,len,"%.2s%s",cwd,path) >= len) return FAIL;
    } else if (mch_isFullName(name)) {
        if ((int)strlen(path) >= len) return FAIL;
        strcpy((char *)buf,path);
    } else {
        if (path[0] && path[1] == ':') {
            /* Drive-relative names must be resolved on that drive. */
            int old = _dos_curdrv();
            int drive = TOUPPER_ASC(path[0])-'A';
            _dos_chgdrv(drive);
            if (_dos_curdrv()!=drive || !getcwd(cwd,sizeof cwd)) { _dos_chgdrv(old); return FAIL; }
            _dos_chgdrv(old);
            path += 2;
        } else if (!getcwd(cwd,sizeof cwd)) return FAIL;
        if (snprintf((char *)buf,len,"%s/%s",cwd,path) >= len) return FAIL;
    }
    slash_adjust(buf);
    simplify_filename(buf);
    return OK;
}
void fname_case(char_u *n UNUSED, int len UNUSED) { }
long mch_getperm(char_u *n) { stat_T s; return stat((char *)n,&s) ? -1 : (long)s.st_mode; }
int mch_setperm(char_u *n, long p) { return chmod((char *)n,(mode_t)p) == 0 ? OK : FAIL; }
int mch_fsetperm(int fd UNUSED, long p UNUSED) { return OK; } /* no per-handle permissions */
void mch_copy_sec(char_u *f UNUSED, char_u *t UNUSED) { }
void mch_copy_xattr(char_u *f UNUSED, char_u *t UNUSED) { }
vim_acl_T mch_get_acl(char_u *n UNUSED) { return NULL; }
void mch_set_acl(char_u *n UNUSED, vim_acl_T a UNUSED) { }
void mch_free_acl(vim_acl_T a UNUSED) { }
void mch_hide(char_u *n UNUSED) { }
int mch_isdir(char_u *n) { stat_T s; return stat((char *)n,&s)==0 && S_ISDIR(s.st_mode); }
int mch_isrealdir(char_u *n) { return mch_isdir(n); }
int mch_can_exe(char_u *n, char_u **path, int use_path UNUSED)
{ if (path) *path=NULL; return access((char *)n,X_OK)==0; }
int mch_nodetype(char_u *n)
{
    stat_T s;
    if (stat((char *)n,&s)) return NODE_NORMAL;
    return S_ISREG(s.st_mode)||S_ISDIR(s.st_mode) ? NODE_NORMAL : NODE_OTHER;
}
void mch_free_mem(void) { }
void mch_exit(int r)
{
    exiting=TRUE;
    stoptermcap(); settmode(TMODE_COOK);
    if (full_screen) { cursor_on(); out_str((char_u *)"\033[0m"); }
    out_flush();
    ml_close_all(TRUE);
    restore_console();
    exit(r);
}
void mch_settmode(tmode_T m UNUSED) { }
void get_stty(void) { }
int get_tty_info(int fd UNUSED, ttyinfo_T *i UNUSED) { return FAIL; }
void mch_setmouse(int on UNUSED) { }
void check_mouse_termcode(void) { }
int mch_get_shellsize(void) { Columns=96; Rows=31; return OK; }
void mch_calc_cell_size(struct cellsize *s) { s->cs_xpixel=8; s->cs_ypixel=16; }
int mch_report_winsize(int f UNUSED,int r UNUSED,int c UNUSED) { return FAIL; }
void mch_set_shellsize(void) { }
void mch_new_shellsize(void) { }
int mch_call_shell(char_u *cmd, int options)
{
    char name[256], args[256];
    int rc, was_raw = cur_tmode == TMODE_RAW;
    if (options & (SHELL_READ|SHELL_WRITE)) {
        emsg("Human68k filters require :set shelltemp"); return -1;
    }
    if (vim_snprintf(name,sizeof name,"%s%s%s%s%s",p_sh,
            cmd ? " " : "",cmd ? (char *)p_shcf : "",
            cmd ? " " : "",cmd ? (char *)cmd : "") >= (int)sizeof name) {
        emsg("Human68k command line exceeds 255 bytes"); return -1;
    }
    rc=_dos_exec2(2,name,args,0);
    if (rc < 0) {
        if (!(options&SHELL_SILENT)) emsg("Cannot find Human68k shell; set shell=COMMAND.X");
        return -1;
    }
    settmode(TMODE_COOK);
    restore_console();
    rc=_dos_exec2(0,name,args,0);
    if (isatty(0)) {
        saved_stdin=_dos_ioctrlgt(0);
        _dos_ioctrlst(0,saved_stdin|0x20);
        saved_break=_dos_breakck(-1); _dos_breakck(0);
    }
    if (was_raw) settmode(TMODE_RAW);
    return rc;
}
char_u *mch_get_cmd_output_direct(char **a UNUSED,char_u *i UNUSED,int f UNUSED,int *len)
{ if (len) *len=0; return NULL; }
void mch_breakcheck(int force UNUSED)
{
    if (isatty(0) && _dos_keysns()) {
        char_u c=(char_u)_dos_getc();
        if (c==3) got_int=TRUE;
        else add_to_input_buf_csi(&c,1);
    }
}
int mch_expandpath(garray_T *g,char_u *p,int flags)
{
    char_u *copy=vim_strsave(p), *q;
    int n, start=g->ga_len, i;
    if (copy==NULL) return 0;
    for (q=copy; *q; MB_PTR_ADV(q)) if (*q=='\\') *q='/';
    n=unix_expandpath(g,copy,0,flags,FALSE);
    vim_free(copy);
    for (i=start;i<g->ga_len;++i) slash_adjust(((char_u **)g->ga_data)[i]);
    return n;
}
int mch_expand_wildcards(int n UNUSED,char_u **p UNUSED,int *count,char_u ***files,int f UNUSED)
{ *count=0; *files=NULL; return FAIL; }
int mch_has_exp_wildcard(char_u *p) { return vim_strpbrk(p,(char_u *)"*?[") != NULL; }
int mch_has_wildcard(char_u *p) { return mch_has_exp_wildcard(p) || vim_strchr(p,'$')!=NULL; }
int mch_get_random(char_u *b UNUSED,int len UNUSED) { return FAIL; }

void slash_adjust(char_u *p) { while (*p) { if (*p == (p_ssl ? 92 : 47)) *p = psepc; MB_PTR_ADV(p); } }

/* Human68k is single-user; Newlib declares but does not implement these. */
#include <pwd.h>
#include <grp.h>
uid_t getuid(void) { return 0; }
gid_t getgid(void) { return 0; }
struct passwd *getpwuid(uid_t id UNUSED) { return NULL; }
struct group *getgrgid(gid_t id UNUSED) { return NULL; }
mode_t umask(mode_t m) { static mode_t mask=0; mode_t old=mask; mask=m; return old; }
extern int __doserr2errno(int error);
int chmod(const char *name, mode_t mode)
{
    int attr = _dos_chmod(name, -1);
    if (attr >= 0) attr = _dos_chmod(name, (mode & 0222) ? (attr & ~1) : (attr | 1));
    if (attr < 0) { errno=__doserr2errno(-attr); return -1; }
    return 0;
}
int access(const char *name, int mode)
{
    struct stat s;
    if (stat(name,&s)<0) return -1;
    if (((mode&W_OK) && !(s.st_mode&0222)) || ((mode&X_OK) && !(s.st_mode&0111))) {
        errno=EACCES; return -1;
    }
    return 0;
}
