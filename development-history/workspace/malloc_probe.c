#include <stdlib.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
static struct slot { unsigned char *p; size_t size; unsigned char marker; } slots[1024];
static uint32_t state=0x68302;
static uint32_t next(void) { state=state*1664525+1013904223; return state; }
static int check(struct slot *s) {
 if (!s->p) return 1;
 for (int i=0;i<8;i++) if(s->p[i]!=s->marker || s->p[s->size-i-1]!=s->marker) return 0;
 return 1;
}
int main(void) {
 for(int n=0;n<30000;n++) {
  unsigned i=(next()>>16)&1023;struct slot *s=&slots[i];
  if(!check(s)) { printf("canary %d %u\n",n,i);return 1; }
  free(s->p);s->size=16+((next()>>8)&8191);s->marker=next()>>24;
  s->p=malloc(s->size);if(!s->p) {printf("allocation %d\n",n);return 2;}
  memset(s->p,s->marker,8);memset(s->p+s->size-8,s->marker,8);
  if(n%2000==0) {printf("iteration %d\n",n);fflush(stdout);}
 }
 for(int i=0;i<1024;i++) {if(!check(&slots[i])) return 3;free(slots[i].p);}
 puts("PASS allocator canaries");return 0;
}
