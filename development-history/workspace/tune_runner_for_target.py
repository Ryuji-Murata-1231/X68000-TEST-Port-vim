from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/upstream_tests.py';s=p.read_text()
s=s.replace("    modified = original.replace('set shellslash", "    modified = original.replace('set shellslash",1)
needle="    (td / 'runtest.vim').write_text(modified)"
insert="    modified = modified.replace('timer_start(RunningWithValgrind() ? 90000 : 45000,', 'timer_start(600000,')\n"
insert+="    modified = modified.replace('\" If there is an extra argument filter', 'let g:x68_alltests=copy(s:tests)\\n\\n\" If there is an extra argument filter')\n"
assert needle in s;s=s.replace(needle,insert+needle,1)
s=s.replace('for s:x68_other in s:tests\\n','for s:x68_other in g:x68_alltests\\n',1)
needle="    with (OUT / 'logs' / (stem + '.console')).open('wb') as console:"
insert="    shutil.copy2(td/(name+'.vim'),OUT/'logs'/(stem+'.fixture.vim'))\n"
assert needle in s;s=s.replace(needle,insert+needle,1);p.write_text(s)
p=r/'tests/subst_helper.py';s=p.read_text().replace("for letter in 'VWXYZQRSTU':", "for letter in 'GHIJKLMNOPQRSTUVWXYZF':");p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text()
a=s.index("        elif filename=='test_filter_cmd.vim':");b=s.index("        elif filename=='test_regexp_utf8.vim':",a)
s=s[:a]+'''        elif filename=='test_filter_cmd.vim':
            text=text.replace("if has('win32')", "if has('win32') || has('human68k')")
            # Harness sets helpfile explicitly. Keep the /^help/ filter and
            # check both complete matching option values.
            text=text.replace("  call assert_match('^\\\\s*helplang=\\\\w*$', res)", "  call assert_equal(['helplang=en', 'helpfile=' .. &helpfile], split(res))")
            text=text.replace('[" 1 /path/vim.c:  "]', '[" 1 " .. fnamemodify("/path/vim.c", ":p") .. ":  "]')
'''+s[b:]
# Only fname's tcsh case adds a backslash before a newline.
needle="    set shell=tcsh\n    call assert_equal('\"abc' .. \"\\n\" .. 'def\"'"
replacement="    set shell=tcsh\n    call assert_equal('\"abc' .. nr2char(92) .. \"\\n\" .. 'def\"'"
assert needle in s;s=s.replace(needle,replacement,1)
s=s.replace("'test_plugin_tohtml.vim']:","'test_plugin_tohtml.vim','test_spellfile.vim']:",1)
needle="        elif filename=='test_search_stat.vim':"
insert='''        elif filename=='test_spellfile.vim':
            # Leave the tested affix directives unchanged; shorten fixture
            # stems so mkspell's added -utf8 suffix still fits 18 bytes.
            for old,new in [('XtestCHECKCOMPOUNDPATTERN','Xckcomp'),('XtestNOCOMPOUNDSUGS','Xnocmp'),('XtestCIRCUMFIX','Xcirc'),('XtestNOSUGGEST','Xnosug')]:
                text=text.replace(old,new)
'''
assert needle in s;s=s.replace(needle,insert+needle,1)
compile(s,str(p),'exec');p.write_text(s)
