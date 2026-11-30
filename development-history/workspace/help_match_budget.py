from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
t=p/'os_x68k.c';s=t.read_text();(p/'tests/help-performance/pre-budget-os.c').write_bytes(s.encode('utf-8'))
a=s.index('static volatile sig_atomic_t regexp_expired;');b=s.index('static void restore_console',a)
s=s[:a]+'''/* A 10 MHz console can spend over two seconds outside the regexp engine
 * while painting a help window. For syntax redraws, charge matching time
 * cumulatively across the whole window; do not reset the budget per pattern.
 * Interactive search timeouts retain their original wall-clock deadline. */
#define X68_HELP_TIMING 1 /* temporary diagnostic build, removed for release */
static volatile sig_atomic_t regexp_expired;
static unsigned long regexp_deadline, regexp_remaining, regexp_run_started;
static unsigned long regexp_window_started, regexp_match_ticks, regexp_calls;
static unsigned int regexp_poll_count, regexp_depth;
static int regexp_timer_active, regexp_match_budget;
volatile sig_atomic_t *start_timeout(long msec)
{
    regexp_expired=0;
    regexp_poll_count=regexp_depth=0;
    regexp_remaining=(msec+9)/10;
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
        FILE *f=fopen("HCPU.LOG","a");
        if (f) { fprintf(f,"wall_cs=%lu match_cs=%lu calls=%lu expired=%d\\n",ticks()-regexp_window_started,regexp_match_ticks,regexp_calls,regexp_expired); fclose(f); }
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
''' +s[b:];t.write_bytes(s.encode('utf-8'))
t=p/'os_x68k.h';s=t.read_text();needle='int x68_timeout_expired(volatile sig_atomic_t *flag);'
s=s.replace(needle,needle+'\nint x68_regexp_enter(volatile sig_atomic_t *flag);\nvoid x68_regexp_leave(int charged);');t.write_bytes(s.encode('utf-8'))
t=p/'prepare.py';s=t.read_text();needle="    if filename=='regexp_bt.c':"
insert='''    if filename=='regexp.c':
        # Bound total syntax matching work, excluding slow console rendering.
        # All early recursion-error returns precede entry; NFA fallback remains
        # inside the same charged scope. Nested engine calls are charged once.
        for fname, rettype in [('vim_regexec_string','static int'),('vim_regexec_multi','long')]:
            a=f.index('\\n'+fname+'('); b=f.index('\\n}',a)+2
            part=f[a:b]
            part=part.replace('    regexec_T\\trex_save;', '    regexec_T\\trex_save;\\n    int x68_charged;')
            part=part.replace('    rmp->regprog->re_in_use = TRUE;', '    x68_charged = x68_regexp_enter(timeout_flag);\\n    rmp->regprog->re_in_use = TRUE;',1)
            part=part.replace('    return result', '    x68_regexp_leave(x68_charged);\\n    return result')
            assert 'int x68_charged;' in part
            f=f[:a]+part+f[b:]
'''
assert needle in s;s=s.replace(needle,insert+needle,1);t.write_bytes(s.encode('utf-8'))
