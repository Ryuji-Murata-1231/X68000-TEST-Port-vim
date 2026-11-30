from pathlib import Path
r=Path('/e/X68_DEV/projects/vim');p=r/'diff_x68k.c';s=p.read_text()
s=s.replace('    if(ignore_case) for(int i=0;i<2;++i) for(long j=0;j<in.file[i].size;++j) {\n        unsigned char c=in.file[i].ptr[j]; if(c>=\'A\' && c<=\'Z\') in.file[i].ptr[j]=c+\'a\'-\'A\';\n    }', '''    mmfile_t compared[2]={in.file[0],in.file[1]};
    if(ignore_case) for(int i=0;i<2;++i) {
        compared[i].ptr=malloc(compared[i].size+1);
        if(!compared[i].ptr) return 2;
        memcpy(compared[i].ptr,in.file[i].ptr,compared[i].size+1);
        for(long j=0;j<compared[i].size;++j) {
            unsigned char c=compared[i].ptr[j];
            if(c>='A' && c<='Z') compared[i].ptr[j]=c+'a'-'A';
        }
    }''')
s=s.replace('int rc=xdl_diff(&in.file[0],&in.file[1],&params,&cfg,&cb);', 'int rc=xdl_diff(&compared[0],&compared[1],&params,&cfg,&cb);\n    if(ignore_case) {free(compared[0].ptr);free(compared[1].ptr);}')
p.write_text(s)
