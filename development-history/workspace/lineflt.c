/* Native external-filter fixture. SPDX-License-Identifier: MIT */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
struct fdent {char *name;unsigned int flags;};
extern struct fdent __fd_list[];
int main(int argc,char **argv) {
    char line[4096];size_t n;long number=0;
    int prefix=argc==3 && !strcmp(argv[1],"prefix");
    if (!prefix && !(argc==2 && !strcmp(argv[1],"number"))) return 2;
    __fd_list[0].flags|=O_BINARY;__fd_list[1].flags|=O_BINARY;
    while (fgets(line,sizeof line,stdin)) {
        n=strlen(line);
        ++number;
        if (n && line[n-1]=='\n') line[--n]=0;
        if (n && line[n-1]=='\r') line[--n]=0;
        if (prefix) fputs(argv[2],stdout);
        else if (n) printf("%ld    ",number);
        fwrite(line,1,n,stdout);putchar('\n');
    }
    return ferror(stdin)||ferror(stdout)||fflush(stdout)==EOF;
}
