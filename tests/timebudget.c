/* Exercise the real Human68k timer backend, including accumulation/nesting. */
#include <stdio.h>
#include <signal.h>
#include <x68k/iocs.h>
int redrawtime_limit_set;
extern volatile sig_atomic_t *start_timeout(long);
extern void stop_timeout(void);
extern int x68_timeout_expired(volatile sig_atomic_t *);
extern int x68_regexp_enter(volatile sig_atomic_t *);
extern void x68_regexp_leave(int);
static unsigned long now(void) { struct iocs_time t=_iocs_ontime();return t.sec+t.day*8640000UL; }
static int spin(unsigned long cs, volatile sig_atomic_t *flag) {
    unsigned long begin=now();int expired=0;
    while(now()-begin<cs) if(flag && x68_timeout_expired(flag)) {expired=1;break;}
    return expired;
}
#define CHECK(c) do {if(!(c)){printf("FAIL line %d\n",__LINE__);return 1;}}while(0)
int main(void) {
    volatile sig_atomic_t *flag;int outer,inner;
    redrawtime_limit_set=1;flag=start_timeout(100);
    spin(15,NULL);outer=x68_regexp_enter(flag);
    CHECK(outer && !spin(5,flag));x68_regexp_leave(outer);
    CHECK(!*flag);spin(15,NULL);
    outer=x68_regexp_enter(flag);CHECK(spin(8,flag));x68_regexp_leave(outer);stop_timeout();
    flag=start_timeout(100);outer=x68_regexp_enter(flag);inner=x68_regexp_enter(flag);
    CHECK(!spin(6,flag));x68_regexp_leave(inner);x68_regexp_leave(outer);CHECK(!*flag);
    outer=x68_regexp_enter(flag);CHECK(spin(6,flag));x68_regexp_leave(outer);stop_timeout();
    redrawtime_limit_set=0;flag=start_timeout(50);spin(10,NULL);
    CHECK(!x68_regexp_enter(flag));for(int i=0;i<128;++i)x68_timeout_expired(flag);
    CHECK(*flag);stop_timeout();
    puts("PASS: cumulative syntax budget, nesting, drawing gaps, wall-clock search");return 0;
}
