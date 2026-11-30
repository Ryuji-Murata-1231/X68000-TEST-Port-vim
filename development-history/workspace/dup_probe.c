#include <x68k/dos.h>
#include <stdio.h>
int main(void) {
  int saved=_dos_dup(1),fd=_dos_create("REDIR.TXT",0),a,b;
  if(saved<0||fd<0) {printf("dup=%d file=%d\n",saved,fd);return 1;}
  a=_dos_dup2(fd,1); _dos_close(fd);
  _dos_write(1,"redirected\r\n",12);
  b=_dos_dup2(saved,1);_dos_close(saved);
  printf("restored dup2=%d/%d\n",a,b);
  return a<0||b<0;
}
