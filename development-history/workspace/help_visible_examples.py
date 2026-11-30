from pathlib import Path
import shutil,json
p=Path('E:/X68_DEV/projects/vim'); out=p/'tests/help-performance'
for n in ['HSTATE.TXT','HCOLOR.TXT']:
 shutil.copy2(Path('E:/X68_DEV/shared')/n,out/('before-color-'+n.lower()))
for file,old,new in [
 ('help.vim','hi def link helpExample Comment','hi def link helpExample PreProc'),
 ('help.vim','hi def link helpCommand Comment','hi def link helpCommand PreProc'),
 ('helpcode.vim','hi def link x68HelpComment Comment','hi def link x68HelpComment PreProc')]:
 t=p/'runtime/syntax'/file;s=t.read_text(encoding='utf-8');assert old in s;s=s.replace(old,new);t.write_text(s,encoding='utf-8',newline='\n')
t=p/'runtime/syntax/help.vim';s=t.read_text(encoding='utf-8');s=s.replace('hi def link helpHeadline Statement','" The native default text palette makes ANSI blue (Comment) invisible.\n" Use the visible header color for examples, commands and example comments.\nhi def link helpHeadline Statement');t.write_text(s,encoding='utf-8',newline='\n')
t=p/'tests/check.py';s=t.read_text(encoding='utf-8');needle="call assert_equal('x68HelpNumber',synIDattr(synID(4,16,1),'name'))";assert needle in s;s=s.replace(needle,needle+"\ncall assert_equal(hlID('PreProc'),synIDtrans(hlID('helpExample')))\ncall assert_equal(hlID('PreProc'),synIDtrans(hlID('helpCommand')))\ncall assert_equal(hlID('PreProc'),synIDtrans(hlID('x68HelpComment')))");t.write_text(s,encoding='utf-8',newline='\n')
Path('E:/X68_DEV/shared/HS').write_bytes((out/'STATE.EX').read_bytes())
print('Help palette visibility fixed; shared state capture restored to read-only checks')
