#include <stdio.h>
#include <x68k/dos.h>
int main(void) {
 char name[256]="A:\\VIM.X --version",args[256];
 FILE *f=fopen("A:\\VIMLOAD.LOG","wb");
 int rc=_dos_exec2(2,name,args,0);
 fprintf(f,"parse=%d name=%s\r\n",rc,name); fflush(f);
 if(rc>=0) { rc=_dos_exec2(0,name,args,0); fprintf(f,"exec=%d\r\n",rc); }
 fclose(f); printf("Vim load result=%d\n",rc); return 0;
}
