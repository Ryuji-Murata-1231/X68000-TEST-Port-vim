from pathlib import Path
r=Path('E:/X68_DEV/projects/vim');p=r/'config.h';s=p.read_text().replace('#define HAVE_SYS_TIME_H 1','#define HAVE_SYS_TIME_H 1\n#define HAVE_GETTIMEOFDAY 1');p.write_text(s)
p=r/'os_x68k.c';s=p.read_text()
s=s.replace('/* Override the Newlib default 32 KiB stack for recursive Vim operations. */','/* Reserve enough stack for upstream recursive expression parsing. */')
s='\n'.join(line for line in s.split('\n') if 'SHELL.LOG' not in line)
s=s.replace('return (unsigned long)t.sec;', 'return (unsigned long)t.sec + (unsigned long)t.day * 8640000UL;')
idx=s.index('static void restore_console(void)')
s=s[:idx]+'''/* Newlib's default clock has only one-second precision. Anchor calendar
 * time once, then use the IOCS centisecond counter for relative timing. */
int gettimeofday(struct timeval *tv, void *tz UNUSED)
{
    static int initialized;
    static time_t epoch;
    static unsigned long origin;
    unsigned long elapsed;
    if (!initialized) {
        epoch=time(NULL); origin=ticks(); initialized=TRUE;
    }
    elapsed=ticks()-origin;
    if (tv) {
        tv->tv_sec=epoch+elapsed/100;
        tv->tv_usec=(elapsed%100)*10000;
    }
    return 0;
}
static volatile sig_atomic_t regexp_expired;
static unsigned long regexp_deadline;
static unsigned int regexp_poll_count;
static int regexp_timer_active;
volatile sig_atomic_t *start_timeout(long msec)
{
    regexp_expired=0;
    regexp_poll_count=0;
    regexp_deadline=ticks()+(msec+9)/10;
    regexp_timer_active=TRUE;
    return &regexp_expired;
}
void stop_timeout(void) { regexp_timer_active=FALSE; }
int x68_timeout_expired(volatile sig_atomic_t *flag)
{
    if (flag==&regexp_expired && regexp_timer_active
            && (++regexp_poll_count & 63)==0
            && (long)(ticks()-regexp_deadline)>=0)
        regexp_expired=1;
    return *flag;
}
''' + s[idx:]
p.write_text(s)
p=r/'os_x68k.h';s=p.read_text()+'\nint x68_timeout_expired(volatile sig_atomic_t *flag);\n';p.write_text(s)
p=r/'prepare.py';s=p.read_text()
needle="f=(up/'src/version.c').read_text()"
assert needle in s
s=s.replace(needle,'''# No POSIX interval signals: poll IOCS time at regexp timeout checkpoints.
for filename in ['regexp.c','regexp_bt.c','regexp_nfa.c']:
    f=(up/'src'/filename).read_text()
    f=f.replace('*timeout_flag', 'x68_timeout_expired(timeout_flag)') if filename != 'regexp.c' else f
    put(src/filename,f)
'''+needle)
s=s.replace("changed=['evalfunc.c'", "changed=['regexp.c','regexp_bt.c','regexp_nfa.c','evalfunc.c'")
p.write_text(s)
