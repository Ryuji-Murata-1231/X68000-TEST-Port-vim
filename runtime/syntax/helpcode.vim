" Human68k help examples: bounded, highlighting for 10 MHz MC68000.
if exists('b:current_syntax')
  finish
endif
syn match x68HelpStatement "^\s*\zs[a-zA-Z_]\w*"
syn match x68HelpNumber "\<\d\+\>"
syn region x68HelpString start=+'+ skip=+''+ end=+'+ oneline
syn region x68HelpString start=+"+ skip=+\\[\\"]+ end=+"+ oneline
syn match x68HelpComment +^\s*["#].*$+
hi def link x68HelpStatement Statement
hi def link x68HelpNumber Number
hi def link x68HelpString String
hi def link x68HelpComment PreProc
let b:current_syntax='helpcode'
