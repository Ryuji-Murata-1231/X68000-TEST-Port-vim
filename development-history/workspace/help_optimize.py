from pathlib import Path
import shutil, subprocess
p=Path('E:/X68_DEV/projects/vim'); up=p/'../../sources/vim/runtime'
# An overlay keeps upstream intact. Code examples use a contained lexer,
# avoiding two complete Vim grammars and their Lua/Python subgrammars.
code=r'''" Human68k help examples: bounded, contained highlighting for 10 MHz MC68000.
if exists('b:current_syntax')
  finish
endif
syn keyword x68HelpStatement contained let var const final def enddef function endfunction if else elseif endif for endfor while endwhile try catch finally endtry return call echo echomsg execute autocmd augroup command set setlocal source runtime syntax highlight import export vim9script
syn match x68HelpNumber contained "\<\d\+\>"
syn region x68HelpString contained start=+'+ skip=+''+ end=+'+ oneline
syn region x68HelpString contained start=+"+ skip=+\\[\\"]+ end=+"+ oneline
syn match x68HelpComment contained +^\s*["#].*$+
hi def link x68HelpStatement Statement
hi def link x68HelpNumber Number
hi def link x68HelpString String
hi def link x68HelpComment Comment
let b:current_syntax='helpcode'
'''
(p/'runtime/syntax/helpcode.vim').write_text(code)
f=(up/'syntax/help.vim').read_text()
f=f.replace("#{ vim: 'vim', vim9: 'vim', vim9mix: 'vim' }", "#{ vim: 'helpcode', vim9: 'helpcode', vim9mix: 'helpcode' }")
# The same contained lexer serves legacy and Vim9 examples.
f=f.replace("if s:lang !=# 'vim9mix'", "if s:lang !=# 'vim9mix' && (s:lang !=# 'vim9' || s:syntax !=# 'helpcode')")
f=f.replace("  unlet! b:vimsyn_force_vim9script", "  if s:lang ==# 'vim9' && s:syntax ==# 'helpcode'\n    syn cluster helpExampleHighlight_vim9 contains=@helpExampleHighlight_vim\n  endif\n\n  unlet! b:vimsyn_force_vim9script")
# Put a compulsory literal first, then check its left boundary. The BT
# engine can use regstart to reject almost every position without regtry.
f=f.replace(r'\%(^\| \)>', r'>\%(\%(^\| \)>\)\@2<=')
f=f.replace(r'\(^\|[^a-z"[]\)\zs`', r'`\%(\%(^\|[^a-z"[]\)`\)\@2<=')
old='exec $\'syn match helpNote\t"{s:start_word}\\%(note\\|Note\\|NOTE\\|Notes\\):\\={s:end_word}"\''
assert old in f
f=f.replace(old, "\n".join("exec $'syn match helpNote \""+word+r'\%({s:start_word}'+word+r'\)\@'+str(len(word))+r'<=:\={s:end_word}"' + "'" for word in ['note','Note','NOTE','Notes']))
for group, words in [('helpWarning',['WARNING','Warning:']),('helpDeprecated',['DEPRECATED','Deprecated:'])]:
    lines=f.splitlines()
    idx=next(i for i,l in enumerate(lines) if l.startswith("exec $'syn match "+group+'\t'))
    lines[idx]='\n'.join("exec $'syn match "+group+' "'+word+r'\%({s:start_word}'+word+r'\)\@'+str(len(word))+r'<='+ (r':\=' if word.isupper() else '') +r'{s:end_word}"' + "'" for word in words)
    f='\n'.join(lines)+'\n'
f=f.replace('{s:start_word}N', r'N\%({s:start_word}N\)\@1<=')
(p/'runtime/syntax/help.vim').write_text(f)
# Exercise only the runtime changes with the saved release binary first.
w=p/'tests/help-performance/optimized';w.mkdir(exist_ok=True)
shutil.copy2(p/'tools/run68.exe',w/'run68.exe')
(w/'run68.ini').write_text('[environment]\nVIMRUNTIME=E:/X68_DEV/sources/vim/runtime\nVIM=E:/X68_DEV/sources/vim/runtime\n')
s=(p/'tests/help-performance/default/BENCH.EX').read_text().replace('let &runtimepath=$VIMRUNTIME', "let &runtimepath='E:/X68_DEV/projects/vim/runtime,'.$VIMRUNTIME")
(w/'BENCH.EX').write_text(s)
r=subprocess.run([str(w/'run68.exe'),str(p/'tests/help-performance/before.x'),'-N','-u','NONE','-i','NONE','-n','-S','BENCH.EX'],cwd=w,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=90)
(w/'console.log').write_bytes(r.stdout)
print(r.returncode, (w/'STATE.TXT').read_text())
