from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim')
d=p/'tests/help-performance'
d.mkdir(exist_ok=True)
shutil.copy2(p/'vim.x',d/'before.x')
shutil.copy2(p/'os_x68k.c',d/'before-os.c')
for source in ['help.vim','vim.vim']:
    shutil.copy2(p/'../../sources/vim/runtime/syntax'/source,d/('before-'+source))
script=r'''set nocompatible nomore
let &runtimepath=$VIMRUNTIME
let &helpfile=$VIMRUNTIME.'/doc/help.txt'
let g:start=reltime()
VARIANT
source $VIMRUNTIME/defaults.vim
let g:startup=reltimestr(reltime(g:start))
let g:start=reltime()
help
let g:help=reltimestr(reltime(g:start))
let g:start=reltime()
redraw!
let g:redraw=reltimestr(reltime(g:start))
let g:start=reltime()
let g:ids=[]
for ln in range(1,20)
 call add(g:ids,synIDattr(synID(ln,1,1),'name'))
endfor
let g:highlight=reltimestr(reltime(g:start))
call writefile([json_encode({'startup':g:startup,'help':g:help,'redraw':g:redraw,'highlight':g:highlight,'ids':g:ids,'error':v:errmsg,'warning':v:warningmsg,'enc':&encoding,'syntax':&syntax,'profile':has('profile'),'redrawtime':&redrawtime})], 'STATE.TXT')
qa!
'''
for name,variant in [('default',''),('no_examples','let g:help_example_languages={}'),('utf8','set encoding=utf-8')]:
    work=d/name;work.mkdir(exist_ok=True)
    shutil.copy2(p/'tools/run68.exe',work/'run68.exe')
    rt='E:/X68_DEV/sources/vim/runtime'
    (work/'run68.ini').write_text('[environment]\nVIMRUNTIME='+rt+'\nVIM='+rt+'\n',encoding='ascii')
    (work/'BENCH.EX').write_text(script.replace('VARIANT',variant),encoding='ascii')
print('Prepared three diagnostic variants')
