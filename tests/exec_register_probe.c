#include <stdio.h>
#include <stdint.h>
#include <x68k/dos.h>

int main(void)
{
    char name[256]="src/xxd.x -v",args[256];
    register uint32_t d2 __asm__("d2")=0x12345678;
    register uint32_t a2 __asm__("a2")=0x23456780;
    int rc=_dos_exec2(2,name,args,0);
    if (rc<0) return 2;
    __asm__ volatile("" : "+d"(d2),"+a"(a2));
    __asm__ volatile("move.l #0x12345678,%%d2; move.l #0x23456780,%%a2" : : : "d2","a2");
    rc=_dos_exec2(0,name,args,0);
    __asm__ volatile("" : "+d"(d2),"+a"(a2));
    printf("child=%d d2=%08lx a2=%08lx\n",rc,(unsigned long)d2,(unsigned long)a2);
    return d2!=0x12345678 || a2!=0x23456780;
}
