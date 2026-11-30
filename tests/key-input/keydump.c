#include <stdio.h>
#include <x68k/dos.h>
int main(int argc,char **argv) {
    char key[6]; int i,j; FILE *f;
    if(argc!=2 || !(f=fopen(argv[1],"wb"))) return 1;
    for(i=0;i<4;i++) { _dos_fnckeygt(25+i,key); fprintf(f,"%d",25+i);
        for(j=0;j<6;j++) { fprintf(f," %02x",(unsigned char)key[j]); }
        fputc('\n',f); }
    fclose(f); return 0;
}
