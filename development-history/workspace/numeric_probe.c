#include <stdio.h>
#include <math.h>
#include <stdint.h>
static void dump(const char *s,double v) {
 union {double d;uint32_t u[2];} n={v};
 printf("%s %08lx %08lx sign=%d fmt=%f\n",s,(unsigned long)n.u[0],(unsigned long)n.u[1],!!signbit(v),v);
}
int main(void) {
 volatile double zero=-0.0, neg=-1.0, inf=INFINITY;
 dump("zero",zero); dump("division",neg/inf); dump("sin",sin(zero)); dump("tan",tan(zero));
 return 0;
}
