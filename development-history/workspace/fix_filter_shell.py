from pathlib import Path
r=Path('E:/X68_DEV/projects/vim');p=r/'prepare.py';s=p.read_text()
needle="f=(up/'src/version.c').read_text()"
patch='''# COMMAND.X uses DOS quoting and does not support POSIX subshell braces.
f=(up/'src/strings.c').read_text()
a=f.index('vim_strsave_shellescape(')
b=f.index('\\n}',a)+2
part=f[a:b].replace('#ifdef MSWIN','#if defined(MSWIN) || defined(X68K)')
part=part.replace('double_quotes = !powershell && !p_ssl;', 'double_quotes = !powershell;')
f=f[:a]+part+f[b:]
put(src/'strings.c',f)
f=(up/'src/ex_cmds.c').read_text()
a=f.index('find_pipe(')
guard=f.rfind('#if',0,a)
f=f[:guard]+f[guard:].replace('#if !defined(UNIX)', '#if !defined(UNIX) || defined(X68K)',1)
a=f.index('make_filter_cmd(')
b=f.index('append_redir(',a)
# Include the complete function, whose only append_redir is near its end.
b=f.index('\\n}',b)+2
part=f[a:b].replace('#ifdef UNIX','#if defined(UNIX) && !defined(X68K)').replace('#if defined(UNIX)','#if defined(UNIX) && !defined(X68K)')
f=f[:a]+part+f[b:]
put(src/'ex_cmds.c',f)
'''
assert needle in s;s=s.replace(needle,patch+needle)
s=s.replace("changed=['regexp.c'", "changed=['strings.c','ex_cmds.c','regexp.c'")
p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
needle='    patch_runner(td)\n'
patch='''    # The empty input file retains the platform's default DOS format.
    # Upstream checks only win32 here; Human68k has the same CRLF default.
    test=td/'test_writefile.vim'
    original=(UPSTREAM/'src/testdir/test_writefile.vim').read_text()
    a=original.index('func Test_write_binary_file()')
    b=original.index('endfunc',a)
    adapted=original[:a]+original[a:b].replace("if has('win32')", "if has('win32') || has('human68k')")+original[b:]
    test.write_text(adapted)
    (OUT/'platform-tests.patch').write_text(''.join(difflib.unified_diff(original.splitlines(True),adapted.splitlines(True),fromfile='upstream/test_writefile.vim',tofile='human68k/test_writefile.vim')))
'''
assert needle in s;s=s.replace(needle,patch+needle)
p.write_text(s)
