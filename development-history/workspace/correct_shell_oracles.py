from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text();a=s.index("        elif filename=='test_shell.vim':");b=s.index("        elif filename=='test_search.vim':",a)
code='''        elif filename=='test_shell.vim':
            a=text.index('func Test_shellescape()');b=text.index('\\nendfunc',a)
            lines=[]
            for line in text[a:b].splitlines(True):
                if 'call assert_equal(' in line:
                    before,after=line.split(', ',1)
                    expected=before[len('  call assert_equal('):]
                    # Preserve upstream's expected special-character escapes.
                    if 'shellescape("te' in after and "'xt" in after:
                        expected='\\\"\\\\\\\"te\'xt\\\\\\\"\\\"'
                    else:
                        expected='X68_dos_expected('+expected+')'
                    line='  call assert_equal('+expected+', '+after
                lines.append(line)
            oracle='func X68_dos_expected(s)\\n  return \'"\' .. substitute(a:s[1:-2], \'"\', \'""\', \'g\') .. \'"\'\\nendfunc\\n'
            text=oracle+text[:a]+''.join(lines)+text[b:]
            # Human68k shell names do not change its native path convention.
            text=text.replace("let shells = [['cmd', '/c', '\\\\\\\\', '/'],", "let shells = [['command.x', '/c', '\\\\\\\\', '/'],")
'''
# Use repr for the oracle string and the explicit apostrophe expected value.
oracle='''func X68_dos_expected(s)
  return '"' .. substitute(a:s[1:-2], '"', '""', 'g') .. '"'
endfunc
'''
lines=code.splitlines(True)
for i,line in enumerate(lines):
 if line.lstrip().startswith('oracle='):lines[i]='            oracle='+repr(oracle)+'\n'
 if line.lstrip().startswith('expected=') and 'te' in line:lines[i]='                        expected='+repr('"\\"te\'xt\\""')+'\n'
code=''.join(lines)
s=s[:a]+code+s[b:]
s=s.replace("'\\\"foo%\\\"', '\\\"foo%\\\"'", "'\\\"foo%\\\"', '\\\"foo\\\\%\\\"'")
# Unix variable assignment before a command is replaced by actual inherited
# environment changes, with identical missing-runtime assertions.
s=s.replace("'test_winfixbuf.vim','test_unlet.vim']:","'test_winfixbuf.vim','test_unlet.vim','test_startup.vim']:",1)
anchor="        elif filename=='test_xxd.vim':"
extra='''        elif filename=='test_startup.vim':
            a=text.index('func Test_defaults_error()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace("  let out = system('VIMRUNTIME=/tmp ' .. GetVimCommand()", "  let out = system(GetVimCommand()")
            part=part.replace('  let out = system(', "  let $VIMRUNTIME='Xmissingruntime'\\n  let out = system(",1)
            part=part.replace('func Test_defaults_error()\\n', "func Test_defaults_error()\\n  let x68_runtime=$VIMRUNTIME\\n  defer setenv('VIMRUNTIME', x68_runtime)\\n")
            text=text[:a]+part+text[b:]
            text=text.replace("'Xrcdir/.exrc'", "'Xrcdir/_exrc'")
'''
s=s.replace(anchor,extra+anchor);p.write_text(s)
p=r/'config.h';s=p.read_text().replace('#define USR_VIMRC_FILE "$HOME/_vimrc"','#define USR_VIMRC_FILE "$HOME/_vimrc"\n#define USR_EXRC_FILE "_exrc"');p.write_text(s)
p=r/'prepare.py';s=p.read_text();anchor="put(src/'filepath.c',f)";s=s.replace(anchor,"f=f.replace('rettv->vval.v_string = vim_tempname(x, FALSE);', 'rettv->vval.v_string = vim_tempname(x, FALSE);\\n    if (rettv->vval.v_string) slash_adjust(rettv->vval.v_string);')\n"+anchor);p.write_text(s)
import py_compile
py_compile.compile(str(r/'tests/platform_adapt.py'),doraise=True)
print('shell oracle and startup fixtures corrected')
