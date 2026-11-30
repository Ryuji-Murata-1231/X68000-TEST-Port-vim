#!/usr/bin/env python3
"""Run real upstream Vim editing tests under run68x, checking byte output."""
import pathlib, subprocess, json, hashlib, sys
ROOT=pathlib.Path(__file__).resolve().parents[1]
WORK=ROOT/'tests'/'work'
WORK.mkdir(exist_ok=True)
results=[]
PORT_RUNTIME=subprocess.check_output(['cygpath','-m',str(ROOT/'runtime')],text=True).strip()
RUNTIME=subprocess.check_output(['cygpath','-m',str((ROOT/'../../sources/vim/runtime').resolve())],text=True).strip()
def invoke(name,args):
    r=subprocess.run([str(ROOT/'tools'/'run68.exe'),str(ROOT/'vim.x'),*args],cwd=WORK,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
    (WORK/(name+'.log')).write_bytes(r.stdout)
    if r.returncode:
        raise AssertionError(f'{name}: exit {r.returncode}: '+r.stdout.decode('cp932',errors='replace')[-1800:])
    return r.stdout

def ex(name,commands,filename=None,enable_swap=False):
    (WORK/'errors.txt').unlink(missing_ok=True)
    script=WORK/(name+'.ex')
    script.write_bytes(('set nomore\n'+commands.replace('@VIM_RUNTIME@',RUNTIME).replace('@VIM_PORT_RUNTIME@',PORT_RUNTIME)+'\nif len(v:errors)\n call writefile(v:errors,"errors.txt")\n cquit 17\nendif\nqa!\n').encode('cp932'))
    args=['-N','-u','NONE','-i','NONE'] + ([] if enable_swap else ['-n']) + ['-es']
    if filename: args.append(filename)
    args+=['-S',script.name]
    invoke(name,args)
    results.append(name)

version=invoke('version',['--version'])
assert b'1-1428' in version and b'without GUI' in version
results.append('version')

ex('poll',r'''for i in range(2000)
  call assert_equal(0, getchar(0))
endfor
''')

(WORK/'input.txt').write_bytes(b'alpha\nbeta\ngamma\n')
ex('edit',r'''call assert_equal(1, has('human68k'))
call assert_equal(0, has('unix'))
call assert_equal(0, has('fork'))
call assert_equal(0, has('filterpipe'))
call assert_equal('cp932', &encoding)
call assert_equal('unix', &fileformat)
%s/beta/BETA/
set fileformat=unix
w! output.txt
call assert_equal(['alpha','BETA','gamma'], getline(1,'$'))''','input.txt')
assert (WORK/'output.txt').read_bytes()==b'alpha\nBETA\ngamma\n'

(WORK/'dos.txt').write_bytes(b'one\r\ntwo\r\n')
ex('crlf',r'''call assert_equal('dos', &fileformat)
%s/two/THREE/
w! dosout.txt''','dos.txt')
assert (WORK/'dosout.txt').read_bytes()==b'one\r\nTHREE\r\n'

ex('buffers',r'''edit input.txt
let first=bufnr('%')
split dos.txt
call assert_notequal(first,bufnr('%'))
call assert_equal('one',getline(1))
wincmd w
call assert_equal(first,bufnr('%'))
call assert_equal('alpha',getline(1))
tabnew output.txt
call assert_equal(2,tabpagenr('$'))
call assert_equal('BETA',getline(2))
call assert_equal(3,len(glob('*.txt',0,1))>2 ? 3 : 0)''')

ex('undo',r'''call setline(1,['initial','second'])
let &undolevels=&undolevels
normal! gg0cwchanged
call assert_equal('changed',getline(1))
undo
call assert_equal('initial',getline(1))
redo
call assert_equal('changed',getline(1))
w! undo.txt
wundo! undo.dat
call assert_true(filereadable('undo.dat'))''')

# Absolute paths must leave room for the default '~' in a 3-byte extension.
# Keep backup enabled so the actual generated names and old data are checked.
ex('backup_default',r'''call assert_equal('~', &backupext)
call assert_equal(1, &shortname)
call assert_equal(1, &writebackup)
set backup
for mode in ['auto', 'yes', 'no']
 let &backupcopy=mode
 let dir='bdef/'.mode
 call mkdir(dir, 'p')
 for pair in [['plain','plain.~'], ['one.a','one.a~'], ['two.ab','two.ab~'], ['three.txt','three.tx~']]
  let target=fnamemodify(dir.'/'.pair[0], ':p')
  let saved=fnamemodify(dir.'/'.pair[1], ':p')
  call delete(target)
  call delete(saved)
  call writefile(['old'], target)
  execute 'edit! '.fnameescape(target)
  call setline(1, 'new')
  write
  call assert_equal(['new'], readfile(target), mode.': new data')
  call assert_equal(1, filereadable(saved), mode.': '.saved)
  if filereadable(saved)
   call assert_equal(['old'], readfile(saved), mode.': backup data')
  endif
 endfor
endfor
call writefile(glob('bdef/*/*', 0, 1), 'bdef-names.txt')''')

ex('backup',r'''set backup writebackup backupcopy=yes backupext=.bak
call setline(1,['old'])
w! back.txt
call setline(1,['new'])
w!
call assert_equal(['old'],readfile('back_txt.bak'))
call assert_equal(['new'],readfile('back.txt'))
call setline(1,['newest'])
w!
call assert_equal(['new'],readfile('back_txt.bak'))
call assert_equal(['newest'],readfile('back.txt'))''')

jp='日本語の編集\r\n二行目\r\n'.encode('cp932')
(WORK/'sjis.txt').write_bytes(jp)
ex('sjis',r'''call assert_equal('cp932', &encoding)
call assert_equal('日本語の編集',getline(1))
" CP932 0x83,0x5c is one character: a literal backslash must skip its trail.
call assert_equal(-1,match('ソ','\\'))
call assert_equal(2,match('ソ\','\\'))
call assert_equal(2,match('ソA','\ca'))
call assert_equal(1,match('ｶx','x'))
call assert_equal('ソ',matchstr('beforeソafter','ソ'))
%s/二行目/保存確認/
w! jpout.txt''','sjis.txt')
assert (WORK/'jpout.txt').read_bytes()=='日本語の編集\r\n保存確認\r\n'.encode('cp932')

binary=b'A\x00B\r\nC\x1aD\xff\n'
(WORK/'binary.dat').write_bytes(binary)
# -b must precede file read; use a standalone script here.
(WORK/'binary.ex').write_text('w! binout.dat\nqa!\n')
invoke('binary',['-N','-u','NONE','-i','NONE','-n','-b','-es','binary.dat','-S','binary.ex'])
assert (WORK/'binout.dat').read_bytes()==binary
results.append('binary')

# Feed actual Normal/Insert/Ex keystrokes, without Ex mode.
(WORK/'keys').write_bytes(b'ihello\rworld\x1bgg0cwHELLO\x1b:set ff=unix\r:w! keys.txt\r:qa!\r')
invoke('normal',['-N','-u','NONE','-i','NONE','-n','-s','keys'])
assert (WORK/'keys.txt').read_bytes()==b'HELLO\nworld\n'
results.append('normal')

ex('diff',r'''call setline(1,['one','two'])
vnew
call setline(1,['one','three'])
diffthis
wincmd p
diffthis
diffupdate
call assert_true(&diff)
call assert_equal('two',getline(2))''')

ex('paths',r'''edit input.txt
let n=bufnr('%')
edit ./input.txt
call assert_equal(n,bufnr('%'))
call assert_equal('alpha',getline(1))
call assert_equal(0,rename('output.txt','renamed.txt'))
call assert_true(filereadable('renamed.txt'))
call assert_equal(0,rename('renamed.txt','output.txt'))''')


# Check synchronous Human68k child execution with a tiny native .x fixture.
subprocess.run(['m68k-xelf-gcc','-m68000','-O2',str(ROOT/'tests'/'shell.c'),'-o',str(WORK/'shell.x')],check=True)
ex('shell',r'''set shell=shell.x shellcmdflag=/c shelltemp
silent !x68-test
call assert_equal(0,v:shell_error)
call assert_equal(['/c','x68-test'],readfile('shell.ok'))
let captured=system('capture')
call assert_equal(0,v:shell_error)
call assert_equal("CAP_OUT\nCAP_ERR\n",substitute(captured,"\r","",'g'))
call mkdir('childdir', 'p')
let parent_cwd=getcwd()
call system('changedir')
call assert_equal(0,v:shell_error)
call assert_equal(parent_cwd,getcwd())
call assert_true(filereadable('shell.ok'))''')

ex('shorten',r'''call setline(1,['a much longer original line'])
w! short.txt
call setline(1,['x'])
w!
call assert_equal(['x'],readfile('short.txt'))''')
assert (WORK/'short.txt').read_bytes()==b'x\r\n'

ex('vim9',r'''def g:X68Add(a: number, b: number): number
 return a + b
enddef
call assert_equal(42,X68Add(19,23))
def g:X68Loops(): number
  var total = 0
  if total == 0
    while false
      total = 999
    endwhile
    var n = 0
    while n < 4
      total += n
      n += 1
    endwhile
    for value in [4, 5]
      total += value
    endfor
  endif
  return total
enddef
call assert_equal(15,X68Loops())''')


ex('swaps',r'''set directory=.
call setline(1,['modified unnamed buffer'])
preserve
let first_swap = swapname(bufnr())
call assert_notequal('',first_swap)
new
call setline(1,['second unnamed buffer'])
preserve
call assert_notequal('',swapname(bufnr()))
call assert_notequal(first_swap,swapname(bufnr()))''',enable_swap=True)

ex('handles',r'''set directory=. hidden
let v:errmsg=''
for i in range(42)
 enew!
 call setline(1, ['buffer '.i])
 preserve
 call assert_notequal('', swapname(bufnr()))
endfor
call assert_true(len(getbufinfo({'buflisted':1})) >= 42)
call writefile(['all descriptors open'], 'handles.out')
call assert_equal('',v:errmsg)
%bwipeout!
''',enable_swap=True)
assert (WORK/'handles.out').read_bytes()==b'all descriptors open\n'

(WORK/'input.c').write_bytes(b'int main(void) { return 0; }\n')
ex('runtime',r'''let $VIMRUNTIME='@VIM_RUNTIME@'
execute 'set runtimepath=' . fnameescape('@VIM_PORT_RUNTIME@') . ',' . fnameescape($VIMRUNTIME)
execute 'set helpfile=' . fnameescape($VIMRUNTIME . '/doc/help.txt')
syntax on
call assert_equal('c',&filetype)
call assert_true(hlexists('cComment'))
syntax off
help quickref
call assert_equal('help',&buftype)''','input.c')

ex('help',r"""let $VIMRUNTIME='@VIM_RUNTIME@'
let &runtimepath='@VIM_PORT_RUNTIME@,'. $VIMRUNTIME
let &helpfile=$VIMRUNTIME.'/doc/help.txt'
source $VIMRUNTIME/defaults.vim
syntax on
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
call setline(1,['*test* |help| '."'number'".' `:w` CTRL-X <Enter> [count] {name}', 'NOTE WARNING', 'example >vim', '  let answer = 42', '<', 'heading~'])
setlocal filetype=help syntax=help
call assert_equal('helpHyperTextEntry',synIDattr(synID(1,2,1),'name'))
call assert_equal('helpHyperTextJump',synIDattr(synID(1,9,1),'name'))
call assert_equal('helpOption',synIDattr(synID(1,16,1),'name'))
call assert_equal('helpNote',synIDattr(synID(2,1,1),'name'))
call assert_equal('helpWarning',synIDattr(synID(2,6,1),'name'))
call assert_equal('x68HelpStatement',synIDattr(synID(4,3,1),'name'))
call assert_equal('x68HelpNumber',synIDattr(synID(4,16,1),'name'))
call assert_equal(hlID('PreProc'),synIDtrans(hlID('helpExample')))
call assert_equal(hlID('PreProc'),synIDtrans(hlID('helpCommand')))
call assert_equal(hlID('PreProc'),synIDtrans(hlID('x68HelpComment')))
call assert_equal('helpHeader',synIDattr(synID(6,1,1),'name'))
new
setlocal filetype=help syntax=help
call setline(1,['example >vim']+repeat(['  let value = 42'],60)+['<','afterblock'])
call assert_equal('x68HelpStatement',synIDattr(synID(50,3,1),'name'))
call assert_equal('',synIDattr(synID(63,3,1),'name'))
call assert_equal('',v:errmsg)
""")

from timeout_check import check_timeout
check_timeout()
results.append('timeout')

from keyboard_check import check_keyboard
check_keyboard()
results.append('keyboard')

from cursor_check import check_cursor
check_cursor()
results.append('cursor')

from startup_check import check_startup
check_startup()
results.append('startup')

report={'passed':results,'count':len(results),'upstream':json.loads((ROOT/'UPSTREAM.json').read_text()),'vim_x_sha256':hashlib.sha256((ROOT/'vim.x').read_bytes()).hexdigest()}
(ROOT/'tests'/'results.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
print('PASS: '+', '.join(results))

