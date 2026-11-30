from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
t=p/'tests/check.py';s=t.read_text();needle='from startup_check import check_startup'
case=r'''ex('help',r"""let $VIMRUNTIME='@VIM_RUNTIME@'
let &runtimepath='@VIM_PORT_RUNTIME@,'. $VIMRUNTIME
let &helpfile=$VIMRUNTIME.'/doc/help.txt'
source $VIMRUNTIME/defaults.vim
call assert_equal(2000,&redrawtime)
let v:errmsg=''
help
call assert_equal('help',&buftype)
call assert_equal('help',&syntax)
call assert_equal('help',b:current_syntax)
call assert_equal('',v:errmsg)
let helpbuf=bufnr()
help helphelp
call assert_equal('helphelp.txt',expand('%:t'))
tag help.txt
call assert_equal('help.txt',expand('%:t'))
pop
call assert_equal('helphelp.txt',expand('%:t'))
helpclose
new
call setline(1,['*test* |help| '+"'number'"+' `:w` CTRL-X <Enter> [count] {name}', 'NOTE WARNING', 'example >vim', '  let answer = 42', '<', 'heading~'])
setlocal filetype=help syntax=help
call assert_equal('helpHyperTextEntry',synIDattr(synID(1,2,1),'name'))
call assert_equal('helpHyperTextJump',synIDattr(synID(1,9,1),'name'))
call assert_equal('helpOption',synIDattr(synID(1,16,1),'name'))
call assert_equal('helpNote',synIDattr(synID(2,1,1),'name'))
call assert_equal('helpWarning',synIDattr(synID(2,6,1),'name'))
call assert_equal('x68HelpStatement',synIDattr(synID(4,3,1),'name'))
call assert_equal('x68HelpNumber',synIDattr(synID(4,16,1),'name'))
call assert_equal('helpHeader',synIDattr(synID(6,1,1),'name'))
call assert_equal('',v:errmsg)
""")

'''
assert "ex('help'," not in s;s=s.replace(needle,case+needle);t.write_text(s)
wrapper=p/'tests/help-performance/run_upstream.py'
wrapper.write_text('''"""Run related upstream tests without overwriting the full-suite record."""
from pathlib import Path
source=Path(__file__).resolve().parents[1]/'upstream_tests.py'
script=source.read_text().replace("OUT = ROOT / 'tests/upstream-suite'", "OUT = ROOT / 'tests/help-performance/upstream'")
exec(compile(script,str(source),'exec'),dict(__name__='__main__',__file__=str(source)))
''')
