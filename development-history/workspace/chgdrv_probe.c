#include <stdio.h>
#include <x68k/dos.h>
int main(void) {
    int drive=_dos_curdrv();
    int result=_dos_chgdrv(drive);
    int actual=_dos_curdrv();
    printf("requested=%d result=%d actual=%d\n",drive,result,actual);
    return result>drive && actual==drive ? 0 : 1;
}
