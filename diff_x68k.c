/* Human68k normal diff frontend for Vim's pinned LibXDiff (LGPL-2.1+).
 * The upstream xdiff sources are compiled separately without Vim internals. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include "xdiff/xdiff.h"
int _stack_size=128*1024;
struct input { mmfile_t file[2]; int changed; };
static void range(long start,long count) {
    if (!count) printf("%ld",start);
    else if (count==1) printf("%ld",start+1);
    else printf("%ld,%ld",start+1,start+count);
}
static void lines(mmfile_t *file,long start,long count,const char *prefix) {
    char *p=file->ptr,*end=p+file->size;
    for (long n=0;n<start && p<end;++n) { while(p<end && *p++!='\n') {} }
    while(count-- && p<end) {
        fputs(prefix,stdout);
        while(p<end && *p!='\n') putchar(*p++);
        putchar('\n'); if(p<end) ++p;
    }
}
static int hunk(long a,long ac,long b,long bc,void *opaque) {
    struct input *in=opaque; in->changed=1;
    range(a,ac); putchar(ac?(bc?'c':'d'):'a'); range(b,bc); putchar('\n');
    lines(&in->file[0],a,ac,"< ");
    if(ac && bc) puts("---");
    lines(&in->file[1],b,bc,"> ");
    return ferror(stdout)?-1:0;
}
static int load(const char *name,mmfile_t *file) {
    FILE *fp=fopen(name,"rb"); if(!fp) {perror(name);return -1;}
    if(fseek(fp,0,SEEK_END) || (file->size=ftell(fp))<0 || fseek(fp,0,SEEK_SET)) {fclose(fp);return -1;}
    file->ptr=malloc(file->size+1);
    if(!file->ptr || fread(file->ptr,1,file->size,fp)!=(size_t)file->size) {fclose(fp);return -1;}
    file->ptr[file->size]=0; fclose(fp); return 0;
}
int main(int argc,char **argv) {
    struct input in={0}; xpparam_t params={0}; xdemitconf_t cfg={0}; xdemitcb_t cb={0};
    const char *names[2]; int n=0,ignore_case=0;
    for(int i=1;i<argc;++i) {
        if(!strcmp(argv[i],"--binary")) continue;
        if(argv[i][0]=='-' && argv[i][1]) {
            for(char *p=argv[i]+1;*p;++p) switch(*p) {
                case 'a': break;
                case 'b': params.flags|=XDF_IGNORE_WHITESPACE_CHANGE;break;
                case 'w': params.flags|=XDF_IGNORE_WHITESPACE;break;
                case 'Z': params.flags|=XDF_IGNORE_WHITESPACE_AT_EOL;break;
                case 'B': params.flags|=XDF_IGNORE_BLANK_LINES;break;
                case 'i': ignore_case=1;break;
                default: fprintf(stderr,"diff: unsupported option %s\n",argv[i]); return 2;
            }
        } else if(n<2) names[n++]=argv[i]; else return 2;
    }
    if(n!=2 || load(names[0],&in.file[0]) || load(names[1],&in.file[1])) return 2;
    mmfile_t compared[2]={in.file[0],in.file[1]};
    if(ignore_case) for(int i=0;i<2;++i) {
        compared[i].ptr=malloc(compared[i].size+1);
        if(!compared[i].ptr) return 2;
        memcpy(compared[i].ptr,in.file[i].ptr,compared[i].size+1);
        for(long j=0;j<compared[i].size;++j) {
            unsigned char c=compared[i].ptr[j];
            if(c>='A' && c<='Z') compared[i].ptr[j]=c+'a'-'A';
        }
    }
    cfg.hunk_func=hunk; cb.priv=&in;
    int rc=xdl_diff(&compared[0],&compared[1],&params,&cfg,&cb);
    if(ignore_case) {free(compared[0].ptr);free(compared[1].ptr);}
    free(in.file[0].ptr);free(in.file[1].ptr);
    return rc<0?2:in.changed;
}
