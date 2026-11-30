from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'os_x68k.c';s=p.read_text()
needle='int mch_call_shell(char_u *cmd, int options)'
assert needle in s;s=s.replace(needle,Path('capture_backend.txt').read_text()+needle,1)
s=s.replace('    rc=_dos_exec2(0,name,args,environment);','''    struct x68_redirect redirected;
    if (x68_redirect_handles(&redirected)==FAIL) {
        vim_free(environment); emsg("Cannot redirect Human68k standard handles"); return -1;
    }
    rc=_dos_exec2(0,name,args,environment);
    x68_restore_handles(&redirected);''',1)
p.write_text(s)
p=r/'os_x68k.h';s=p.read_text();s+='\nint x68_call_shell_with_io(unsigned char *command, unsigned char *input, unsigned char *output, int flags);\n';p.write_text(s)
p=r/'prepare.py';s=p.read_text()
needle="(src/'auto').mkdir(exist_ok=True)"
insert='''f=(up/'src/misc1.c').read_text()
a=f.index('\\nget_cmd_output(');b=f.index('\\n}',a)+2
part=f[a:b].replace('command = make_filter_cmd(cmd, infile, tempname);', 'command = vim_strsave(cmd);')
part=part.replace('call_shell(command, SHELL_DOOUT | SHELL_EXPAND | flags);', 'x68_call_shell_with_io(command, infile, tempname, SHELL_DOOUT | SHELL_EXPAND | flags);')
f=f[:a]+part+f[b:]
put(src/'misc1.c',f)

'''
assert needle in s;s=s.replace(needle,insert+needle,1).replace("changed=['screen.c'","changed=['misc1.c','screen.c'",1);p.write_text(s)
p=r/'tests/shell.c';s=p.read_text().replace('#include <stdio.h>','#include <stdio.h>\n#include <string.h>',1)
s=s.replace('    return fclose(f)', '    if (argc>2 && !strcmp(argv[2],"capture")) { puts("CAP_OUT"); fflush(stdout); fputs("CAP_ERR\\n",stderr); }\n    return fclose(f)',1);p.write_text(s)
p=r/'tests/check.py';s=p.read_text().replace("call assert_equal(['/c','x68-test'],readfile('shell.ok'))''')", "call assert_equal(['/c','x68-test'],readfile('shell.ok'))\nlet captured=system('capture')\ncall assert_equal(0,v:shell_error)\ncall assert_equal(\"CAP_OUT\\nCAP_ERR\\n\",substitute(captured,\"\\r\",\"\",'g'))''')",1);p.write_text(s)
