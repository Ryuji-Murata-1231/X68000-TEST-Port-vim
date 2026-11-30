from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/os_x68k.c');s=p.read_text()
s=s.replace('    *(long *)block=size;', '''    { FILE *fp=fopen("PARENTENV.TXT","wb"); if(fp) {
      fprintf(fp,"getenv=%s entries=\\n",getenv("VIMRUNTIME")?getenv("VIMRUNTIME"):"NONE");
      for(entry=environ;*entry;++entry) fprintf(fp,"%s\\n",*entry);
      fclose(fp);
    } }
    *(long *)block=size;''')
p.write_text(s)
