/* Verify that a child Vim restores all four caller-defined arrow strings. */
#include <stdio.h>
#include <string.h>
#include <x68k/dos.h>
int main(int argc, char **argv) {
    char original[4][6], after[4][6], name[1024], tail[256];
    const char custom[4][6]={"UP!","LEFT!","RGT!","DOWN!"};
    int i,rc,ok=1;
    if (argc!=2) return 2;
    for (i=0;i<4;i++) { _dos_fnckeygt(25+i,original[i]); _dos_fnckeyst(25+i,custom[i]); }
    snprintf(name,sizeof name,"%s -N -u NONE -i NONE -n -S CHECK.EX",argv[1]);
    rc=_dos_exec2(2,name,tail,NULL);
    if (rc>=0) rc=_dos_exec2(0,name,tail,NULL);
    for (i=0;i<4;i++) {
        _dos_fnckeygt(25+i,after[i]);
        if (memcmp(after[i],custom[i],6)!=0) ok=0;
        _dos_fnckeyst(25+i,original[i]);
    }
    FILE *f=fopen("RESTORE.TXT","wb");
    if (!f) return 3;
    fprintf(f,"exit=%d restored=%d\n",rc,ok); fclose(f);
    return rc!=0 || !ok;
}
