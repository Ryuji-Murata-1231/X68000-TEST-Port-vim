set nocompatible nomore
let &runtimepath='E:/X68_DEV/projects/vim/runtime,'.$VIMRUNTIME
let &helpfile=$VIMRUNTIME.'/doc/help.txt'
profile start LOAD.LOG
profile file *
let g:start=reltime()

source $VIMRUNTIME/defaults.vim
let g:startup=reltimestr(reltime(g:start))
let g:start=reltime()
syntime on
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
redir! > SYN.LOG
silent syntime report
redir END
call writefile([json_encode({'startup':g:startup,'help':g:help,'redraw':g:redraw,'highlight':g:highlight,'ids':g:ids,'error':v:errmsg,'warning':v:warningmsg,'enc':&encoding,'syntax':&syntax,'profile':has('profile'),'redrawtime':&redrawtime})], 'STATE.TXT')
qa!
