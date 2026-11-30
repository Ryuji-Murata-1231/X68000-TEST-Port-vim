from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'build/src/ex_docmd.c'
s=p.read_text()
s=s.replace('STRCPY(IObuff, _(e_not_an_editor_command));', '''fprintf(stderr,"X68BAD cmd=[%s] idx=%d line=%ld src=%s\\n", ea.cmd, (int)ea.cmdidx, (long)SOURCING_LNUM, SOURCING_NAME);
            STRCPY(IObuff, _(e_not_an_editor_command));''')
s=s.replace('ex_quit_all(exarg_T *eap)\n{', 'ex_quit_all(exarg_T *eap)\n{\n    fprintf(stderr,"X68QUIT cmd=[%s] line=%ld src=%s\\n",eap->cmd,(long)SOURCING_LNUM,SOURCING_NAME);')
p.write_text(s)
p=r/'tests/exec_register_probe.c'
s=p.read_text().replace('    rc=_dos_exec2(0,name,args,0);','    __asm__ volatile("move.l #0x12345678,%%d2; move.l #0x23456780,%%a2" : : : "d2","a2");\n    rc=_dos_exec2(0,name,args,0);')
p.write_text(s)
