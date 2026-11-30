#include <x68k/dos.h>
#include <string.h>
#include <stdio.h>
int main(int argc,char **argv) {
 char block[4096] __attribute__((aligned(4)))={0};
 char name[256],args[256];
 *(long *)block=sizeof block;
 memcpy(block+4,"CUSTOM=VALUE\0VIMRUNTIME=E:/X68_DEV/projects/vim/t/runtime\0",54);
 strcpy(name,argc>1?"src/command.x /c envchild.x":"envchild.x");
 int rc=_dos_exec2(2,name,args,block);
 printf("resolve=%d env=%lx\n",rc,(unsigned long)block);
 if(rc>=0) rc=_dos_exec2(0,name,args,block);
 printf("child=%d\n",rc);return rc<0;
}
