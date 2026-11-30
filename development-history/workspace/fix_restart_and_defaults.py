from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text()
a=s.index("a=f.index('    {\"regexpengine\",')")
b=s.index("a=f.index('    {\"shell\",')",a)
s=s[:a]+s[b:]
needle="    f=f.replace('*timeout_flag'"
pos=s.index(needle)
s=s[:pos]+'''    if filename=='regexp.c':
        f=f.replace('    // reg_iswordc() uses rex.reg_buf', '    if (regexp_engine == AUTOMATIC_ENGINE && enc_dbcs)\\n        regexp_engine = BACKTRACKING_ENGINE;\\n\\n    // reg_iswordc() uses rex.reg_buf')
'''+s[pos:]
needle="put(src/'memline.c',f)"
patch='''a=f.index('\\nfindswapname(')
b=f.index('\\n}',a)+2
part=f[a:b].replace('#if !defined(UNIX)', '#if !defined(UNIX) || defined(X68K)')
part=part.replace('# ifdef MSWIN','# if defined(MSWIN) || defined(X68K)').replace('#ifdef MSWIN','#if defined(MSWIN) || defined(X68K)')
f=f[:a]+part+f[b:]
'''
assert needle in s;s=s.replace(needle,patch+needle)
needle="f=(up/'src/version.c').read_text()"
patch='''# Newlib provides the C/POSIX locale; no external locale program is needed.
f=(up/'src/locale.c').read_text()
a=f.index('\\nfind_locales(void)')
b=f.index('\\n}',a)+2
part=f[a:b].replace('# ifndef MSWIN', '# ifdef X68K\\n    locale_list=vim_strsave((char_u *)"C\\\\nPOSIX\\\\n");\\n# elif !defined(MSWIN)',1)
f=f[:a]+part+f[b:]
put(src/'locale.c',f)
'''
assert needle in s;s=s.replace(needle,patch+needle)
s=s.replace("changed=['strings.c'", "changed=['locale.c','strings.c'")
p.write_text(s)
p=r/'os_x68k.c';s=p.read_text().replace('void mch_hide(char_u *n UNUSED) { }', 'void mch_hide(char_u *n) { int attr=_dos_chmod((char *)n,-1); if (attr>=0) _dos_chmod((char *)n,attr|2); }');p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
s=s.replace('    if copy:\n        td.parent.mkdir', '''    if copy:
        if td.exists():
            target=td.resolve()
            if not target.is_relative_to(WORK.resolve()) or td.name!='testdir' or not re.fullmatch(r'src[0-9]+',td.parent.name):
                raise RuntimeError('Unsafe worker reset: '+str(target))
            def writable_delete(fn,path,exc):
                os.chmod(path,0o700)
                fn(path)
            shutil.rmtree(target,onexc=writable_delete)
        td.parent.mkdir''')
s=s.replace('def invoke(name, timeout=20, attempt=1, skip=(), td=TD):\n    write_init', '''def invoke(name, timeout=20, attempt=1, skip=(), td=TD):
    # A killed child cannot remove its swap files. Clear generated leftovers
    # only before a fresh process; tests create their deliberate swaps later.
    for path in td.glob('*.sw?'):
        if not (UPSTREAM/'src/testdir'/path.name).exists():
            if path.parent.resolve()!=td.resolve() or not td.resolve().is_relative_to(WORK.resolve()):
                raise RuntimeError('Unsafe swap cleanup')
            os.chmod(path,0o600)
            path.unlink()
    write_init''')
s=s.replace("    (td / 'portinit.vim').write_text", "    (td/'Xswp').mkdir(exist_ok=True)\n    (td / 'portinit.vim').write_text")
s=s.replace("        'set helpfile=$VIMRUNTIME/doc/help.txt',", "        'set helpfile=$VIMRUNTIME/doc/help.txt',\n        'set directory=./Xswp',")
s=s.replace('records = worker(0, names, args.timeout)', 'records = worker(0, names, args.timeout, True)')
p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text()
s=s.replace("'test_conceal.vim']:", "'test_conceal.vim','test_excmd.vim','test_cmdline.vim','test_autocmd.vim']:")
s=s.replace('let swap_fixture = swapname()', 'let swap_fixture = swapname(bufnr())')
needle="        if text!=original:\n"
patch='''        elif filename=='test_excmd.vim':
            text=text.replace('Xappend_skipped_vim9','Xappend9')
        elif filename=='test_autocmd.vim':
            text=text.replace('XnwindowsSwapExists','XnwinSwap')
        elif filename=='test_cmdline.vim':
            a=text.index('func Test_shellcmd_completion()');b=text.index('endfunc',a)
            text=text[:a]+text[a:b].replace('Xfile.exe','Xfile.x')+text[b:]
            a=text.index('func Test_cmdline_complete_various()');b=text.index('endfunc',a)
            part=text[a:b].replace("!has('win32')", "!has('win32') && !has('human68k')")
            part=part.replace("if has('win32')", "if has('win32') || has('human68k')")
            text=text[:a]+part+text[b:]
'''
assert needle in s;s=s.replace(needle,patch+needle)
p.write_text(s)
