/* Human68k console and filesystem backend for upstream Vim.
 * Distributed under the Vim license (see upstream LICENSE).
 */
#include "vim.h"
#include <x68k/dos.h>
#include <x68k/iocs.h>
#include <sys/time.h>
#include <malloc.h>

/* Reserve enough stack for upstream recursive expression parsing. */
int _stack_size = 1024 * 1024;
extern char *_SSTA;
int mch_stackcheck(char *p) { return p >= _SSTA + 16 * 1024; }

/* DOS_FILES does not accept a trailing directory separator. */
#undef stat
int x68_stat(const char *name, struct stat *result)
{
    char path[MAXPATHL];
    size_t len=strlen(name);
    if (len>=sizeof path) { errno=ENAMETOOLONG; return -1; }
    /* DOS_FILES enumerates directory entries; the volume root has no
     * parent entry. Test drive validity through DOS_CURDIR instead. */
    const char *tail=name;
    int drive=0;
    if (ASCII_ISALPHA(tail[0]) && tail[1]==':') {
        drive=TOUPPER_ASC(tail[0])-'A'+1; tail+=2;
    }
    if ((*tail=='/' || *tail=='\\') && (tail[1]==0
                || (tail[1]=='.' && tail[2]==0))) {
        char current[256];
        int rc=_dos_curdir(drive,current);
        if (rc<0) { errno=ENOENT; return -1; }
        memset(result,0,sizeof *result);
        result->st_mode=S_IFDIR|0777;
        return 0;
    }
    memcpy(path,name,len+1);
    while (len>1 && (path[len-1]=='/' || path[len-1]=='\\')
            && !(len==3 && path[1]==':')) path[--len]=0;
    if (len==1 && (path[0]=='/' || path[0]=='\\')) strcat(path,".");
    else if (len==3 && path[1]==':' && (path[2]=='/' || path[2]=='\\')) strcat(path,".");
    return stat(path,result);
}
#define stat(n,s) x68_stat((n),(s))
int mch_remove(char_u *name)
{
    int attr=_dos_chmod((char *)name,-1);
    if (attr>=0 && (attr&1)) _dos_chmod((char *)name,attr&~1);
    return unlink((char *)name);
}
FILE *x68_fopen(const char *name, const char *mode)
{
    char binary_mode[8];
    size_t len=strlen(mode);
    if (len+2>sizeof binary_mode) { errno=EINVAL; return NULL; }
    strcpy(binary_mode,mode);
    if (!strchr(mode,'b')) { binary_mode[len]='b'; binary_mode[len+1]=0; }
    return fopen(name,binary_mode);
}
static char *shell_environment(void)
{
    extern char **environ;
    size_t size=sizeof(long)+1024;
    char **entry,*block,*out;
    const char *path=getenv("PATH");
    if (path) size+=strlen(path)+6;
    for (entry=environ; *entry; ++entry) if (**entry) size+=strlen(*entry)+1;
    if (size>65536) { emsg("Human68k environment exceeds 64 KiB"); return NULL; }
    block=(char *)alloc_clear(size);
    if (block==NULL) return NULL;
    *(long *)block=size;
    out=block+sizeof(long);
    for (entry=environ; *entry; ++entry) {
        if (**entry==0 || (path && strncmp(*entry,"path=",5)==0)) continue;
        size_t len=strlen(*entry)+1;
        memcpy(out,*entry,len); out+=len;
    }
    /* COMMAND.X and Human68k EXEC search the case-sensitive "path".
     * Keep Vim's conventional PATH authoritative after :let $PATH=... . */
    if (path) { memcpy(out,"path=",5); strcpy(out+5,path); }
    return block;
}
static int saved_break = -1;
static int saved_stdin = -1;
/* Human68k's default Left is ^H, indistinguishable from Backspace.
 * Keep the DOS/FEP input path, but give the four arrows distinct terminal
 * sequences while Vim owns the console. Never change F1/ASK bindings. */
static char saved_arrow_keys[4][6];
static int arrow_keys_active;
static void setup_arrow_keys(void)
{
    static const char keys[4][6] = {
        "\033[A", "\033[D", "\033[C", "\033[B"
    }; /* DOS FNCKEY 25=Up, 26=Left, 27=Right, 28=Down. */
    int i;
    if (arrow_keys_active) return;
    for (i=0; i<4; ++i) {
        _dos_fnckeygt(25+i, saved_arrow_keys[i]);
        _dos_fnckeyst(25+i, keys[i]);
    }
    arrow_keys_active=TRUE;
}
static void restore_arrow_keys(void)
{
    int i;
    if (!arrow_keys_active) return;
    for (i=0; i<4; ++i) _dos_fnckeyst(25+i, saved_arrow_keys[i]);
    arrow_keys_active=FALSE;
}
static unsigned long ticks(void)
{
    struct iocs_time t = _iocs_ontime();
    return (unsigned long)t.sec + (unsigned long)t.day * 8640000UL; /* IOCS counts centiseconds since boot. */
}
/* Newlib's default clock has only one-second precision. Anchor calendar
 * time once, then use the IOCS centisecond counter for relative timing. */
int gettimeofday(struct timeval *tv, void *tz UNUSED)
{
    static int initialized;
    static time_t epoch;
    static unsigned long origin;
    unsigned long elapsed;
    if (!initialized) {
        struct tm cal={0};
        unsigned long date=_dos_getdate(), tod=_dos_gettim2();
        cal.tm_year=((date>>9)&127)+80;
        cal.tm_mon=((date>>5)&15)-1;
        cal.tm_mday=date&31;
        cal.tm_hour=(tod>>16)&31;
        cal.tm_min=(tod>>8)&63;
        cal.tm_sec=tod&63;
        epoch=mktime(&cal); origin=ticks(); initialized=TRUE;
    }
    elapsed=ticks()-origin;
    if (tv) {
        tv->tv_sec=epoch+elapsed/100;
        tv->tv_usec=(elapsed%100)*10000;
    }
    return 0;
}
/* A 10 MHz console can spend over two seconds outside the regexp engine
 * while painting a help window. For syntax redraws, charge matching time
 * cumulatively across the whole window; do not reset the budget per pattern.
 * Interactive search timeouts retain their original wall-clock deadline. */
static volatile sig_atomic_t regexp_expired;
static unsigned long regexp_deadline, regexp_remaining, regexp_run_started;
static unsigned long regexp_window_started, regexp_match_ticks, regexp_calls;
static unsigned int regexp_poll_count, regexp_depth;
static int regexp_timer_active, regexp_match_budget;
volatile sig_atomic_t *start_timeout(long msec)
{
    regexp_expired=0;
    regexp_poll_count=regexp_depth=0;
    regexp_remaining=msec > 0 ? (unsigned long)msec/10+(msec%10 != 0) : 0;
    regexp_window_started=ticks();
    regexp_deadline=regexp_window_started+regexp_remaining;
    regexp_match_ticks=regexp_calls=0;
    regexp_match_budget=redrawtime_limit_set;
    regexp_timer_active=TRUE;
    return &regexp_expired;
}
void stop_timeout(void)
{
#ifdef X68_HELP_TIMING
    if (regexp_timer_active && regexp_match_budget) {
        unsigned long window_elapsed=ticks()-regexp_window_started;
        FILE *f=fopen("HCPU.LOG","a");
        if (f) { fprintf(f,"wall_cs=%lu match_cs=%lu calls=%lu expired=%d\n",window_elapsed,regexp_match_ticks,regexp_calls,regexp_expired); fclose(f); }
    }
#endif
    regexp_timer_active=FALSE;
}
int x68_regexp_enter(volatile sig_atomic_t *flag)
{
    if (flag != &regexp_expired || !regexp_timer_active || !regexp_match_budget)
        return FALSE;
    if (regexp_depth++ == 0) {
        regexp_run_started=ticks();
        regexp_deadline=regexp_run_started+regexp_remaining;
        ++regexp_calls;
    }
    return TRUE;
}
void x68_regexp_leave(int charged)
{
    if (!charged || !regexp_timer_active || regexp_depth == 0) return;
    if (--regexp_depth == 0) {
        unsigned long elapsed=ticks()-regexp_run_started;
        regexp_match_ticks+=elapsed;
        if (elapsed >= regexp_remaining) {
            regexp_remaining=0;
            regexp_expired=1;
        } else regexp_remaining-=elapsed;
    }
}
int x68_timeout_expired(volatile sig_atomic_t *flag)
{
    if (flag==&regexp_expired && regexp_timer_active
            && (!regexp_match_budget || regexp_depth != 0)
            && (++regexp_poll_count & 63)==0
            && (long)(ticks()-regexp_deadline)>=0)
        regexp_expired=1;
    return *flag;
}
static void restore_console(void)
{
    restore_arrow_keys();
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
        if (p_wd) mch_delay(p_wd, MCH_DELAY_IGNOREINPUT);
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
            if (ms != 0) read_error_exit();
        }
        if (ms == 0) break;
    } while (ms < 0 || (unsigned long)(ticks() - start) < (unsigned long)((ms + 9) / 10));
    return FALSE;
}
static int wait_with_timers(long ms, int *interrupted, int ignore)
{
    int change=typebuf.tb_change_cnt;
    int ready=ui_wait_for_chars_or_timer(ms,wait_chars,interrupted,ignore)==OK;
    /* inchar_loop must return to vgetc when feedkeys() changes typeahead,
     * even when no raw console bytes were read. */
    return ready || typebuf_changed(change);
}
int mch_inchar(char_u *buf, int len, long ms, int change)
{ return inchar_loop(buf, len, ms, change, wait_with_timers, NULL); }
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
/* Resolve the portable runtime before options expand $VIMRUNTIME.
 * Human68k's PSP records the real executable directory even for PATH
 * launches from another working directory. Explicit user paths win. */
void mch_early_init(void)
{
    extern char *_PSP;
    const struct dos_psp *psp=(const struct dos_psp *)_PSP;
    const char *vim=getenv("VIM"), *runtime=getenv("VIMRUNTIME");
    static const char *subdirs[]={"VIM", "runtime", ""};
    char candidate[MAXPATHL], defaults[MAXPATHL];
    size_t len;

    if ((vim && *vim) || (runtime && *runtime) || psp==NULL) return;
    len=strnlen(psp->exe_path,sizeof psp->exe_path);
    if (len==0 || len==sizeof psp->exe_path) return;
    for (size_t i=0;i<sizeof subdirs/sizeof subdirs[0];++i) {
        if (len+strlen(subdirs[i])+16>=sizeof candidate) continue;
        memcpy(candidate,psp->exe_path,len);
        candidate[len]=0;
        if (candidate[len-1]!='/' && candidate[len-1]!='\\')
            strcat(candidate,"/");
        strcat(candidate,subdirs[i]);
        strcpy(defaults,candidate);
        if (*subdirs[i]) strcat(defaults,"/");
        strcat(defaults,"defaults.vim");
        if (access(defaults,R_OK)==0) {
            setenv("VIM",candidate,1);
            setenv("VIMRUNTIME",candidate,1);
            return;
        }
    }
}
void mch_init(void)
{
    if (getenv("PATH")==NULL && getenv("path")!=NULL)
        setenv("PATH",getenv("path"),1);
    if (isatty(0)) {
        saved_stdin = _dos_ioctrlgt(0);
        _dos_ioctrlst(0, saved_stdin | 0x20); /* binary console input */
        saved_break = _dos_breakck(-1);
        _dos_breakck(0);
        setup_arrow_keys();
        atexit(restore_console);
    }
    /* A relative ./ swap entry is resolved beside the edited file by
     * Vim. Keep an absolute startup-directory fallback for a nonexistent
     * or read-only parent directory, as other ports use /tmp. */
    char startup_dir[MAXPATHL];
    if (getcwd(startup_dir,sizeof startup_dir)) {
        forward_slash((char_u *)startup_dir);
        char_u *escaped=vim_strsave_escaped((char_u *)startup_dir,(char_u *)" ,");
        if (escaped) {
            char defaults[MAXPATHL * 2 + 4];
            vim_snprintf(defaults,sizeof defaults,".,%s",escaped);
            set_string_default("dir",(char_u *)defaults);
            set_string_option_direct((char_u *)"dir",-1,(char_u *)defaults,OPT_FREE,0);
            vim_free(escaped);
        }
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
/* Newlib getpid is an ENOSYS stub. A Human68k PSP identifies a live
 * process; synchronous children retain their ancestors' memory blocks. */
pid_t getpid(void) { return (pid_t)(uintptr_t)_dos_getpdb(); }
long mch_get_pid(void) { return getpid(); }
int mch_process_running(long pid)
{
    uintptr_t block=(uintptr_t)_dos_getpdb()-sizeof(struct dos_mep);
    if (pid<=0 || pid>=0x00c00000) return FALSE;
    for (int depth=0;depth<64;++depth) {
        if (block<0x2000 || block>=0x00c00000-16 || (block&1)) break;
        if (block+16==(uintptr_t)pid) return TRUE;
        /* Ancestors can include Human68k's supervisor-only OS block.
         * IOCS reads it legally, rather than dereferencing protected RAM. */
        uintptr_t end=(uintptr_t)_iocs_b_lpeek((void *)(block+8));
        if (end<=block+16 || end>0x00c00000) break;
        uintptr_t parent=(uintptr_t)_iocs_b_lpeek((void *)(block+4)) & 0x00ffffff;
        if (parent==block) break;
        block=parent;
    }
    return FALSE;
}

int mch_dirname(char_u *s, int len) { return getcwd((char *)s,len) ? OK : FAIL; }
int mch_isFullName(char_u *p)
{ return ASCII_ISALPHA(p[0]) && p[1] == ':' && vim_ispathsep(p[2]); }
/* No symbolic links exist on Human68k: absolute path components can
 * be reduced lexically, including a /.. that resolves to the volume root. */
static void x68_reduce_absolute(char_u *name)
{
    char_u *head=name+3,*read=head,*write=head;
    size_t positions[MAXPATHL/2]; int count=0;
    if (!ASCII_ISALPHA(name[0]) || name[1]!=':' || !vim_ispathsep(name[2])) return;
    int trailing=STRLEN(name)>3 && vim_ispathsep(name[STRLEN(name)-1]);
    while (*read) {
        while (vim_ispathsep(*read)) ++read;
        char_u *part=read;
        while (*read && !vim_ispathsep(*read)) MB_PTR_ADV(read);
        size_t length=read-part;
        if (!length || (length==1 && part[0]=='.')) continue;
        if (length==2 && part[0]=='.' && part[1]=='.') {
            if (count) write=name+positions[--count];
            continue;
        }
        positions[count++]=write-name;
        if (write>head) *write++=psepc;
        memmove(write,part,length); write+=length;
    }
    if (trailing && write>head) *write++=psepc;
    *write=0;
}
int mch_FullName(char_u *name, char_u *buf, int len, int force UNUSED)
{
    char cwd[MAXPATHL];
    char *path = (char *)name;
    /* The name of an unnamed :source buffer is a Vim event label, not
     * a Human68k drive/path. A colon cannot occur in a real basename. */
    if (STRNCMP(name, ":source buffer=", 15)==0) {
        if ((int)STRLEN(name)>=len) return FAIL;
        STRCPY(buf,name); return OK;
    }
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
    x68_reduce_absolute(buf);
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
void mch_hide(char_u *n) { int attr=_dos_chmod((char *)n,-1); if (attr>=0) _dos_chmod((char *)n,attr|2); }
int mch_isdir(char_u *n) { stat_T s; return stat((char *)n,&s)==0 && S_ISDIR(s.st_mode); }
int mch_isrealdir(char_u *n) { return mch_isdir(n); }
static int executable_at(const char *directory, size_t length,
        const char *name, char_u **result)
{
    char candidate[MAXPATHL];
    const char *extensions[]={"", ".x", ".z"};
    for (int i=0;i<3;++i) {
        if (vim_snprintf(candidate,sizeof candidate,"%.*s%s%s%s",(int)length,
                    directory,length ? "/" : "",name,extensions[i]) >= (int)sizeof candidate)
            continue;
        struct stat st;
        if (stat(candidate,&st)==0 && S_ISREG(st.st_mode) && (st.st_mode&0111)) {
            if (result) *result=FullName_save((char_u *)candidate,FALSE);
            return TRUE;
        }
    }
    return FALSE;
}
int mch_can_exe(char_u *n, char_u **path, int use_path)
{
    if (path) *path=NULL;
    if (executable_at("",0,(char *)n,path)) return TRUE;
    if (!use_path || vim_strpbrk(n,(char_u *)"/\\:")!=NULL) return FALSE;
    const char *entry=getenv("PATH");
    if (!entry) entry=getenv("path");
    if (!entry) return FALSE;
    do {
        const char *end=strchr(entry,';');
        size_t length=end ? (size_t)(end-entry) : strlen(entry);
        if (executable_at(entry,length,(char *)n,path)) return TRUE;
        if (!end) break;
        entry=end+1;
    } while (*entry);
    return FALSE;
}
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
int mch_get_shellsize(void)
{
    static int initialized;
    if (!initialized) { Columns=96; Rows=31; initialized=TRUE; }
    /* Human68k has no resize notification. Keep explicit :set dimensions
     * when returning from a shell or checking the terminal again. */
    return OK;
}
void mch_calc_cell_size(struct cellsize *s) { s->cs_xpixel=8; s->cs_ypixel=16; }
int mch_report_winsize(int f UNUSED,int r UNUSED,int c UNUSED) { return FAIL; }
void mch_set_shellsize(void) { }
void mch_new_shellsize(void) { }
/* COMMAND.X cannot merge stderr through shell syntax. system() already
 * has explicit temporary filenames: redirect DOS handles transactionally. */
static char_u *capture_input, *capture_output;
int x68_call_shell_with_io(char_u *command, char_u *input, char_u *output, int flags)
{
    char_u *saved_input=capture_input,*saved_output=capture_output;
    /* system() must not lend the editor's console to its child. In the
     * absence of explicit input, match the upstream null-input behavior. */
    capture_input=input ? input : ((flags & SHELL_EXPAND) ? (char_u *)"NUL" : NULL);
    capture_output=output;
    int result=call_shell(command,flags);
    capture_input=saved_input; capture_output=saved_output;
    return result;
}
struct x68_redirect { int saved[3], input, output; };
static void x68_restore_handles(struct x68_redirect *state)
{
    for (int i=0;i<3;++i) if (state->saved[i]>=0) {
        _dos_dup2(state->saved[i],i); _dos_close(state->saved[i]);
        state->saved[i]=-1;
    }
    if (state->input>=0) _dos_close(state->input);
    if (state->output>=0) _dos_close(state->output);
}
static int x68_redirect_handles(struct x68_redirect *state)
{
    for (int i=0;i<3;++i) state->saved[i]=-1;
    state->input=state->output=-1;
    fflush(NULL);
    if (capture_input) {
        state->saved[0]=_dos_dup(0);
        state->input=_dos_open((char *)capture_input,0);
        if (state->saved[0]<0 || state->input<0 || _dos_dup2(state->input,0)<0) goto failed;
    }
    if (capture_output) {
        state->saved[1]=_dos_dup(1); state->saved[2]=_dos_dup(2);
        state->output=_dos_create((char *)capture_output,0);
        if (state->saved[1]<0 || state->saved[2]<0 || state->output<0
                || _dos_dup2(state->output,1)<0 || _dos_dup2(state->output,2)<0) goto failed;
    }
    return OK;
failed:
    x68_restore_handles(state);
    return FAIL;
}

int mch_call_shell(char_u *cmd, int options)
{
    char name[MAXPATHL + 256], args[256], *environment;
    int rc, was_raw = cur_tmode == TMODE_RAW;
    char saved_cwd[MAXPATHL];
    int have_cwd = getcwd(saved_cwd, sizeof saved_cwd) != NULL;
    if (options & (SHELL_READ|SHELL_WRITE)) {
        emsg("Human68k filters require :set shelltemp"); return -1;
    }
    /* The 255-byte tail excludes the executable pathname. */
    if (cmd && STRLEN(cmd) + STRLEN(p_shcf) + 1 > 255) {
        emsg("Human68k command line exceeds 255 bytes"); return -1;
    }
    if (vim_snprintf(name,sizeof name,"%s%s%s%s%s",p_sh,
            cmd ? " " : "",cmd ? (char *)p_shcf : "",
            cmd ? " " : "",cmd ? (char *)cmd : "") >= (int)sizeof name) {
        emsg("Human68k command line exceeds 255 bytes"); return -1;
    }
    environment=shell_environment();
    if (environment==NULL) return -1;
    rc=_dos_exec2(2,name,args,environment);
    if (rc < 0) {
        if (!(options&SHELL_SILENT)) emsg("Cannot find Human68k shell; set shell=COMMAND.X");
        vim_free(environment);
        return -1;
    }
    settmode(TMODE_COOK);
    restore_console();
    malloc_trim(0);
    struct x68_redirect redirected;
    if (x68_redirect_handles(&redirected)==FAIL) {
        if (isatty(0)) {
            saved_stdin=_dos_ioctrlgt(0);
            _dos_ioctrlst(0,saved_stdin|0x20);
            saved_break=_dos_breakck(-1); _dos_breakck(0);
            setup_arrow_keys();
        }
        if (was_raw) settmode(TMODE_RAW);
        vim_free(environment); emsg("Cannot redirect Human68k standard handles"); return -1;
    }
    rc=_dos_exec2(0,name,args,environment);
    /* DOS EXEC shares the drive's working directory with its caller.
     * A shell/child :cd must not move the parent editor's relative files. */
    if (have_cwd && chdir(saved_cwd) != 0)
        emsg("Cannot restore working directory after Human68k shell");
    x68_restore_handles(&redirected);
    vim_free(environment);
    if (isatty(0)) {
        saved_stdin=_dos_ioctrlgt(0);
        _dos_ioctrlst(0,saved_stdin|0x20);
        saved_break=_dos_breakck(-1); _dos_breakck(0);
        setup_arrow_keys();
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
    char_u *copy, *q;
    /* No Human68k filename can contain this literal component. Avoid
     * compiling an unbounded regexp just to establish that fact. */
    if (STRLEN(p)>MAXPATHL && !mch_has_exp_wildcard(p)) return 0;
    copy=vim_strsave(p);
    int n, start=g->ga_len, i;
    if (copy==NULL) return 0;
    for (q=copy; *q; MB_PTR_ADV(q))
        if (*q=='\\' && q[1] != '+'
                && (vim_isfilec(q[1]) || q[1]=='*' || q[1]=='?'))
            *q='/';
    n=unix_expandpath(g,copy,0,flags,FALSE);
    vim_free(copy);
    for (i=start;i<g->ga_len;++i) slash_adjust(((char_u **)g->ga_data)[i]);
    return n;
}
int mch_expand_wildcards(int n UNUSED,char_u **p UNUSED,int *count,char_u ***files,int f UNUSED)
{ *count=0; *files=NULL; return FAIL; }
int mch_has_exp_wildcard(char_u *p) { return vim_strpbrk(p,(char_u *)"*?[") != NULL; }
int mch_has_wildcard(char_u *p)
{
    for (; *p; MB_PTR_ADV(p))
        if (vim_strchr((char_u *)"*?[{`$",*p) || (*p=='~' && p[1])) return TRUE;
    return FALSE;
}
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

/* GCC's m68k soft-float division loses the sign when a finite numerator
 * is divided by infinity (also reproduced outside Vim). Keep IEEE-754
 * signed zero at this compiler-runtime boundary. */
extern double __real___divdf3(double, double);
double __wrap___divdf3(double numerator, double denominator)
{
    union { double d; uint32_t bits[2]; } a={numerator},b={denominator},result;
    result.d=__real___divdf3(numerator,denominator);
    if ((result.bits[0]&0x7fffffffU)==0 && result.bits[1]==0)
        result.bits[0]=(a.bits[0]^b.bits[0])&0x80000000U;
    return result.d;
}

/* Human68k cannot encode an absolute path into a single 18+3 filename.
 * Use a stable 64-bit prefix of SHA-256 over its folded, normalized name.
 * The "h" plus 16 hexadecimal digits leaves room for a backup suffix. */
char_u *x68_path_hash_name(const char_u *name)
{
    if (name==NULL) return NULL;
    char_u *folded=str_foldcase((char_u *)name,(int)STRLEN(name),NULL,0);
    if (folded==NULL) return NULL;
    for (char_u *p=folded; *p; MB_PTR_ADV(p)) if (*p=='\\') *p='/';
    char_u *digest=sha256_bytes(folded,(int)STRLEN(folded),NULL,0);
    char_u *result=alloc(18);
    if (result) { result[0]='h';mch_memmove(result+1,digest,16);result[17]=NUL; }
    vim_free(folded);
    return result;
}

/* Newlib's heap follows the fixed startup stack. Return unused tail pages
 * before synchronous EXEC so the child can use physical main memory. */
void *sbrk(ptrdiff_t increment)
{
    extern char *_HSTA,*_HEND,*_HMAX,*_PSP;
    static char *current;
    char *previous,*next,*boundary;
    if (!current) current=_HSTA;
    previous=current;
    if ((increment>0 && (size_t)increment>(size_t)(_HMAX-current))
            || (increment<0 && (size_t)(-(increment+1))+1>(size_t)(current-_HSTA))) {
        errno=ENOMEM; return (void *)-1;
    }
    next=current+increment;
    boundary=(char *)(((uintptr_t)next+0x3fff)&~(uintptr_t)0x3fff);
    if (next>_HEND || (increment<0 && boundary<_HEND)) {
        if (!_PSP || boundary>_HMAX
                || _dos_setblock(_PSP,(uintptr_t)boundary-(uintptr_t)_PSP)<0) {
            errno=ENOMEM; return (void *)-1;
        }
        _HEND=boundary;
    }
    current=next;
    return previous;
}

unsigned long x68_seed_ticks(void) { return ticks(); }
