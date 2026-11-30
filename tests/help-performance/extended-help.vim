" Vim help syntax for Human68k's MC68000 text console.
" The upstream help grammar exceeds the 2 s redraw budget on 10 MHz CPUs.
if exists('b:current_syntax')
  finish
endif
let s:cpo_save=&cpo
set cpo&vim
syn iskeyword @,48-57,_,192-255
syn sync minlines=40
syn match helpHeadline "^[A-Z][-A-Z0-9 .,()_']*$"
syn match helpSectionDelim "^[-=]\{3,}$"
syn include @x68HelpCode syntax/helpcode.vim
unlet! b:current_syntax
syn region helpExample matchgroup=helpIgnore start=/>\%(\%(^\| \)>\)\@2<=[a-z0-9]*$/ end=/^[^ \t]/me=e-1 end=/^</ contains=@x68HelpCode keepend
syn match helpHyperTextJump "|\%(\\|\)\@2<![#-)!+-~]\+|" contains=helpBar
syn match helpHyperTextEntry "\*[#-)!+-~]\+\*\ze\%(\s\|$\)" contains=helpStar
syn match helpBar contained "|"
syn match helpStar contained "\*"
syn match helpOption "'[a-z][a-z0-9_]\+'"
syn match helpCommand "`[^`]\+`"
syn match helpHeader "^.*\ze\~$"
syn keyword helpNote note Note NOTE Notes
syn keyword helpWarning WARNING Warning DEPRECATED Deprecated
syn match helpSpecial "CTRL-[-A-Za-z0-9<>]\+"
syn match helpSpecial "<[-a-zA-Z0-9_]\+>"
syn match helpSpecial "\[[-+a-zA-Z0-9_]\+]"
syn match helpSpecial "{[-a-zA-Z0-9_'\"*+/:%#=[\]<>.,]\+}"
syn match helpURL "\<https\=://[^'\" \t<>{}]\+"
hi def link helpHeadline Statement
hi def link helpSectionDelim PreProc
hi def link helpExample Comment
hi def link helpIgnore Ignore
hi def link helpHyperTextJump Identifier
hi def link helpHyperTextEntry String
hi def link helpBar Ignore
hi def link helpStar Ignore
hi def link helpOption Type
hi def link helpCommand Comment
hi def link helpHeader PreProc
hi def link helpNote Todo
hi def link helpWarning Todo
hi def link helpSpecial Special
hi def link helpURL String
let b:current_syntax='help'
let &cpo=s:cpo_save
unlet s:cpo_save
