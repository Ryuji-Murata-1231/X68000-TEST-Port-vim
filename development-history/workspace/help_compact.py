from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
# Keep a small set of literal-led rules. Contained code rules are visited
# only in examples. Navigation/tags/text stay the official help documents.
helptext=r'''" Vim help syntax for Human68k's MC68000 text console.
" The upstream help grammar exceeds the 2 s redraw budget on 10 MHz CPUs.
if exists('b:current_syntax')
  finish
endif
let s:cpo_save=&cpo
set cpo&vim
syn iskeyword @,48-57,_,192-255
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
'''
# Authored files are source inputs; the generator records their unified diff.
(p/'runtime/syntax/help.vim').write_text(helptext)
t=p/'prepare_runtime.py';s=t.read_text();a=s.index('# Human68k help performance')
s=s[:a]+'''# Human68k help performance: authored bounded grammars; include the patches.
for name in ['syntax/help.vim','syntax/helpcode.vim']:
 original=(up/name).read_text() if (up/name).exists() else ''
 ported=(r/'runtime'/name).read_text()
 with (r/'patches/runtime-x68k.patch').open('a') as out:
  out.write(''.join(difflib.unified_diff(original.splitlines(True),ported.splitlines(True),fromfile='upstream/runtime/'+name if original else '/dev/null',tofile='human68k/runtime/'+name)))
'''
# Avoid autoloading the huge filetype table when an earlier rule set ft.
s+='''
name='filetype.vim'
original=(up/name).read_text()
ported=original
for func in ['DetectFromName','DetectFromExt']:
 ported=ported.replace('call dist#ft#'+func+'()', 'if !did_filetype() | call dist#ft#'+func+'() | endif')
(r/'runtime'/name).write_text(ported)
with (r/'patches/runtime-x68k.patch').open('a') as out:
 out.write(''.join(difflib.unified_diff(original.splitlines(True),ported.splitlines(True),fromfile='upstream/runtime/'+name,tofile='human68k/runtime/'+name)))
'''
t.write_text(s)
