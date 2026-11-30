from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text();s=s.replace("elif filename in ['test_options.vim','test_vim9_import.vim','test_vim9_disassemble.vim','test_restricted.vim','test_registers.vim','test_trycatch.vim','test_plugin_netrw.vim','test_xxd.vim']:","elif filename in ['test_options.vim','test_vim9_import.vim','test_vim9_disassemble.vim','test_restricted.vim','test_registers.vim','test_trycatch.vim']:")
p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text();s=s.replace("VIM=winpath(WORK),HOME=winpath(td/'XfakeHOME'))", "VIM=winpath(WORK),HOME=winpath(td/'XfakeHOME'),\n                TEMP=winpath(td),TMP=winpath(td))");p.write_text(s)
p=r/'prepare.py';s=p.read_text();needle="    f=f.replace('*timeout_flag'";insert="""    if filename=='regexp_nfa.c':
        f=f.replace('    prog = alloc(prog_size);', '    if ((re_flags & RE_AUTO) && prog_size > 1024*1024)\\n        goto fail; // retain the compact BT fallback before a huge NFA allocation\\n    prog = alloc(prog_size);')
""";assert needle in s;s=s.replace(needle,insert+needle);p.write_text(s)
print('xxd fixture dispatch, temporary paths and automatic regexp fallback fixed')
