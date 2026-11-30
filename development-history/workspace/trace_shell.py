from pathlib import Path
r=Path('E:/X68_DEV/projects/vim');p=r/'os_x68k.c';s=p.read_text()
s=s.replace('    rc=_dos_exec2(2,name,args,0);', '''    { FILE *fp=fopen("SHELL.LOG","a"); if(fp){fprintf(fp,"request: %s opts=%d\\n",name,options); fclose(fp);} }
    rc=_dos_exec2(2,name,args,0);
    { FILE *fp=fopen("SHELL.LOG","a"); if(fp){fprintf(fp,"resolved: %d %s tail=%d [%s]\\n",rc,name,(unsigned char)args[0],args+1); fclose(fp);} }''')
s=s.replace('    rc=_dos_exec2(0,name,args,0);','''    rc=_dos_exec2(0,name,args,0);
    { FILE *fp=fopen("SHELL.LOG","a"); if(fp){fprintf(fp,"exit: %d\\n",rc); fclose(fp);} }''')
p.write_text(s)
