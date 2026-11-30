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

def ex(name,commands,filename=None):
    (WORK/'errors.txt').unlink(missing_ok=True)
    script=WORK/(name+'.ex')
    script.write_bytes(('set nomore\n'+commands.replace('@VIM_RUNTIME@',RUNTIME).replace('@VIM_PORT_RUNTIME@',PORT_RUNTIME)+'\nif len(v:errors)\n call writefile(v:errors,"errors.txt")\n cquit 17\nendif\nqa!\n').encode('cp932'))
    args=['-N','-u','NONE','-i','NONE','-n','-es']
    if filename: args.append(filename)
    args+=['-S',script.name]
    invoke(name,args)
    results.append(name)

version=invoke('version',['--version'])
assert b'1-1428' in version and b'without GUI' in version
results.append('version')
(WORK/'input.txt').write_bytes(b'alpha\nbeta\ngamma\n')
ex('edit',r'''call assert_equal('cp932', &encoding)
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

ex('backup',r'''set backup writebackup backupcopy=yes backupext=.bak
call setline(1,['old'])
w! back.txt
call setline(1,['new'])
w!
call assert_equal(['old'],readfile('back.txt.bak'))
call assert_equal(['new'],readfile('back.txt'))
call setline(1,['newest'])
w!
call assert_equal(['new'],readfile('back.txt.bak'))
call assert_equal(['newest'],readfile('back.txt'))''')

jp='日本語の編集\r\n二行目\r\n'.encode('cp932')
(WORK/'sjis.txt').write_bytes(jp)
ex('sjis',r'''call assert_equal('cp932', &encoding)
call assert_equal('日本語の編集',getline(1))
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
call assert_equal(['/c','x68-test'],readfile('shell.ok'))''')

ex('shorten',r'''call setline(1,['a much longer original line'])
w! short.txt
call setline(1,['x'])
w!
call assert_equal(['x'],readfile('short.txt'))''')
assert (WORK/'short.txt').read_bytes()==b'x\r\n'

ex('vim9',r'''def g:X68Add(a: number, b: number): number
 return a + b
enddef
call assert_equal(42,X68Add(19,23))''')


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

report={'passed':results,'count':len(results),'upstream':json.loads((ROOT/'UPSTREAM.json').read_text()),'vim_x_sha256':hashlib.sha256((ROOT/'vim.x').read_bytes()).hexdigest()}
(ROOT/'tests'/'results.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
print('PASS: '+', '.join(results))
