/* Small Human68k binary-stream and local-file helpers used by Vim/netrw.
 * Copyright (c) 2026. SPDX-License-Identifier: MIT */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <dirent.h>
#include <sys/stat.h>
#include <unistd.h>
#include <fcntl.h>
static int stream(FILE *in, FILE *out) {
    char buf[4096]; size_t n;
    while ((n=fread(buf,1,sizeof buf,in)) != 0)
        if (fwrite(buf,1,n,out)!=n) return 1;
    return ferror(in) || ferror(out);
}
static const char *tail(const char *s) {
    const char *last=s; for (;*s;++s) if (*s=='/' || *s=='\\') last=s+1;
    return last;
}
static char *join(const char *a,const char *b) {
    char *p=malloc(strlen(a)+strlen(b)+2);
    if (p) sprintf(p,"%s/%s",a,b);
    return p;
}
static int transfer(const char *from,const char *to,int recursive,int move) {
    struct stat st,dt; FILE *in,*out; int rc;
    if (stat(from,&st)) {perror(from);return 1;}
    if (!strcmp(from,to)) {fprintf(stderr,"identical paths\n");return 1;}
    if (move && rename(from,to)==0) return 0;
    if (S_ISDIR(st.st_mode)) {
        DIR *dir; struct dirent *ent;
        if (!recursive) {fprintf(stderr,"directory requires -R: %s\n",from);return 1;}
        if (stat(to,&dt) && mkdir(to,0777)) {perror(to);return 1;}
        dir=opendir(from); if (!dir) return 1;
        rc=0;
        while ((ent=readdir(dir))) {
            char *src,*dst;
            if (!strcmp(ent->d_name,".") || !strcmp(ent->d_name,"..")) continue;
            src=join(from,ent->d_name); dst=join(to,ent->d_name);
            if (!src || !dst || transfer(src,dst,recursive,move)) rc=1;
            free(src);free(dst); if (rc) break;
        }
        closedir(dir); if (!rc && move) rc=rmdir(from)!=0; return rc;
    }
    in=fopen(from,"rb"); if (!in) {perror(from);return 1;}
    out=fopen(to,"wb"); if (!out) {fclose(in);perror(to);return 1;}
    rc=stream(in,out); if (fclose(out)) rc=1; fclose(in);
    if (!rc && move) rc=remove(from)!=0;
    return rc;
}
int main(int argc,char **argv) {
    const char *mode=tail(argv[0]); int i=1,recursive=0,move=!strncmp(mode,"mv",2),rc=0;
    if (!strncmp(mode,"cat",3)) {
        struct fdent {char *name;unsigned int flags;};
        extern struct fdent __fd_list[];
        __fd_list[0].flags|=O_BINARY;__fd_list[1].flags|=O_BINARY;
        if (argc==1) {
            /* Newlib's stdin/stdout descriptors default to text mode. */
            return stream(stdin,stdout);
        }
        for (;i<argc;++i) {FILE *f=fopen(argv[i],"rb");if (!f) return 1;rc|=stream(f,stdout);fclose(f);}return rc;
    }
    for (;i<argc && argv[i][0]=='-';++i) {
        if (!strcmp(argv[i],"--")) {++i;break;}
        if (strcmp(argv[i],"-R") && strcmp(argv[i],"-r") && strcmp(argv[i],"-f")) {
            fprintf(stderr,"unsupported option: %s\n",argv[i]);return 2;
        }
        if (strchr(argv[i],'R') || strchr(argv[i],'r')) recursive=1;
    }
    if (argc-i<2) {fprintf(stderr,"usage: cp [-R] source... destination | mv source... destination\n");return 2;}
    {struct stat st;const char *dest=argv[argc-1];int dir=stat(dest,&st)==0 && S_ISDIR(st.st_mode);
    if (argc-i>2 && !dir) return 2;
    for (;i<argc-1;++i) {char *path=dir?join(dest,tail(argv[i])):NULL;
        if (dir && !path) return 1;
        rc|=transfer(argv[i],path?path:dest,recursive||move,move);free(path);}}
    return rc;
}
