from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'Makefile';s=p.read_text();s=s.replace('CFLAGS := -m68000 -O2 -g -Wall -Wextra ', 'CFLAGS := -m68000 -O2 -g -Wall -Wextra -finput-charset=UTF-8 -fexec-charset=UTF-8 ',1);p.write_text(s)
p=r/'os_x68k.c';s=p.read_text()
s=s.replace('    int rc, was_raw = cur_tmode == TMODE_RAW;', '''    int rc, was_raw = cur_tmode == TMODE_RAW;
    char saved_cwd[MAXPATHL];
    int have_cwd = getcwd(saved_cwd, sizeof saved_cwd) != NULL;''',1)
s=s.replace('    rc=_dos_exec2(0,name,args,environment);\n    x68_restore_handles(&redirected);', '''    rc=_dos_exec2(0,name,args,environment);
    /* DOS EXEC shares the drive's working directory with its caller.
     * A shell/child :cd must not move the parent editor's relative files. */
    if (have_cwd && chdir(saved_cwd) != 0)
        emsg("Cannot restore working directory after Human68k shell");
    x68_restore_handles(&redirected);''',1)
s=s.replace("    for (q=copy; *q; ++q) if (*q=='\\\\') *q='/';", '''    for (q=copy; *q; MB_PTR_ADV(q))
        if (*q=='\\\\' && q[1] != '+'
                && (vim_isfilec(q[1]) || q[1]=='*' || q[1]=='?'))
            *q='/';''',1)
p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
s=s.replace("'set viminfofile=',", "'set viminfofile=',\n        'set columns=80 lines=24',",1)
# Give the large completion file the same fresh-process policy as autocmds.
s=s.replace("\\'test_autocmd.vim\\'], g:testname)", "\\'test_autocmd.vim\\', \\'test_ins_complete.vim\\'], g:testname)",1)
p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text()
s=s.replace("bounded=bounded.replace('set completetimeout=1000','set completetimeout=30000')", "bounded=bounded.replace('set completetimeout=1000','set completetimeout=30000')\n            bounded=bounded.replace(\"    let pad = repeat('y', 60)\", \"    let pad = repeat('y', 60)\")\n            bounded=bounded.replace(\"  let pad = repeat('y', 60)\", \"  unlet b:matches\\n  let pad = repeat('y', 60)\")")
# The other deliberate SwapExists fixture uses the native 8.3 name too.
anchor="        elif filename=='test_textprop.vim':"
addition='''            a=text.index('func Test_window_cmd_wincmd_gf()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace('  let fname', "  let &directory='.'\\n  let fname",1).replace("'.' . fname . '.swp'", "'test_gf.swp'")
            text=text[:a]+part+text[b:]
'''
s=s.replace(anchor,addition+anchor,1)
p.write_text(s)
for p in [r/'tests/upstream_tests.py',r/'tests/platform_adapt.py']:compile(p.read_text(),str(p),'exec')
