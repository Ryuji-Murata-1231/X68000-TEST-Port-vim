#include <stdio.h>
#include <stdint.h>
#include <x68k/dos.h>
int main(void) {
  unsigned long raw=(unsigned long)_dos_malloc(0xffffff);
  int descriptors[64], n=0;
  while(n<64) { int fd=_dos_dup(0); if(fd<0)break; descriptors[n++]=fd; }
  printf("largest_free_raw=%08lx free_handles=%d\n",raw,n);
  while(n>0)_dos_close(descriptors[--n]);
  return 0;
}
