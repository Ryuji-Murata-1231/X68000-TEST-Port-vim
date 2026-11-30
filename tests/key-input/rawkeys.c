#include <stdio.h>
#include <x68k/dos.h>
int main(void) {
    int mode=_dos_ioctrlgt(0), brk=_dos_breakck(-1), c;
    FILE *f=fopen("RAWKEYS.LOG","wb");
    if (!f) return 1;
    _dos_ioctrlst(0,mode|0x20); _dos_breakck(0);
    puts("Press Up Down Left Right BS Delete then q"); fflush(stdout);
    do {
        while (!_dos_keysns()) {}
        c=_dos_getc();
        fprintf(f,"%08lx\n",(unsigned long)c); fflush(f);
        printf("%08lx\n",(unsigned long)c); fflush(stdout);
    } while (c!=113);
    _dos_ioctrlst(0,mode); _dos_breakck(brk); fclose(f);
    return 0;
}
