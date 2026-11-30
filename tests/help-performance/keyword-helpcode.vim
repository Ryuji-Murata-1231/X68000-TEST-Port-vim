" Human68k help examples: bounded, highlighting for 10 MHz MC68000.
if exists('b:current_syntax')
  finish
endif
syn keyword x68HelpStatement let var const final def enddef function endfunction if else elseif endif for endfor while endwhile try catch finally endtry return call echo echomsg execute autocmd augroup command set setlocal source runtime syntax highlight import export vim9script
syn match x68HelpNumber "\<\d\+\>"
syn region x68HelpString start=+'+ skip=+''+ end=+'+ oneline
syn region x68HelpString start=+"+ skip=+\\[\\"]+ end=+"+ oneline
syn match x68HelpComment +^\s*["#].*$+
hi def link x68HelpStatement Statement
hi def link x68HelpNumber Number
hi def link x68HelpString String
hi def link x68HelpComment Comment
let b:current_syntax='helpcode'
