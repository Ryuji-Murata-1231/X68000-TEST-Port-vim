/* Literal printf subset for Human68k shell byte-stream input. MIT license. */
#include <stdio.h>
#include <fcntl.h>
struct fdent {char *name;unsigned int flags;};
extern struct fdent __fd_list[];
int main(int argc,char **argv) {
    const unsigned char *p;
    if (argc!=2) {fputs("usage: printf literal-format\n",stderr);return 2;}
    __fd_list[1].flags|=O_BINARY;
    for (p=(unsigned char *)argv[1];*p;++p) {
        int c=*p;
        if (c=='%' && p[1]=='%') {++p;c='%';}
        else if (c=='%') {fputs("unsupported format conversion\n",stderr);return 2;}
        if (c=='\\' && p[1]) {
            switch (*++p) {
            case 'n': c='\n';break;case 'r':c='\r';break;
            case 't':c='\t';break;case '\\':c='\\';break;
            default:fputs("unsupported escape\n",stderr);return 2;
            }
        }
        if (putchar(c)==EOF) return 1;
    }
    return fflush(stdout)==EOF;
}
