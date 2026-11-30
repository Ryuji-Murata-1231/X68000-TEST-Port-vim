#include <stdio.h>
#include <string.h>
#include <unistd.h>
int main(int argc, char **argv) {
    FILE *f=fopen("shell.ok","wb");
    if (!f) return 2;
    for (int i=1;i<argc;i++) fprintf(f,"%s\n",argv[i]);
    if (argc>2 && !strcmp(argv[2],"capture")) { puts("CAP_OUT"); fflush(stdout); fputs("CAP_ERR\n",stderr); }
    if (fclose(f)) return 3;
    if (argc>2 && !strcmp(argv[2],"changedir")) return chdir("childdir") ? 4 : 0;
    return 0;
}
