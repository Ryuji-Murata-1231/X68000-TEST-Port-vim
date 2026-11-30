from pathlib import Path
import subprocess

r=Path('/e/X68_DEV/projects/vim')
td=r/'t/src/testdir'
s=(r/'../../sources/vim/src/testdir/util/gen_opt_test.vim').read_text()
s=s.replace("let fullname = substitute(line, '.*{\"\\([^\"]*\\)\".*', '\\1', '')", "let fullname = substitute(line, '.*{\"\\([^\"]*\\)\".*', '\\1', '')\n  call writefile([string(line('.')) . ':' . fullname], 'PROG.LOG', 'a')")
assert "'PROG.LOG'" in s
(td/'GENDBG.VIM').write_text(s)
(td/'DBG.EX').write_text('set nocompatible nomore encoding=utf-8\nedit ../optiondefs.h\nbadd ../../runtime/doc/options.txt\nsource GENDBG.VIM\n')
(td/'PROG.LOG').unlink(missing_ok=True)
try:
    p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-S','DBG.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=180)
    output=p.stdout
    print('exit',p.returncode)
except subprocess.TimeoutExpired as e:
    output=e.stdout or b''
    print('timeout')
(r/'tests/upstream-suite/generator-debug.log').write_bytes(output)
print(output.decode('cp932',errors='replace')[-2200:])
print((td/'PROG.LOG').read_text(errors='replace')[-1800:] if (td/'PROG.LOG').exists() else 'No progress records')
