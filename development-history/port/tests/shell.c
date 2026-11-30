#include <stdio.h>
int main(int argc, char **argv) {
    FILE *f=fopen("shell.ok","wb");
    if (!f) return 2;
    for (int i=1;i<argc;i++) fprintf(f,"%s\n",argv[i]);
    return fclose(f) ? 3 : 0;
}
