from pathlib import Path
import shutil

r=Path('E:/X68_DEV/projects/vim')
d=Path('E:/X68_DEV/shared/VG')
d.mkdir(exist_ok=True)
shutil.copy2(r/'tests/baseline-before-fixes/vim.x',d/'VIM.X')
up=r/'../../sources/vim'
shutil.copy2(up/'src/optiondefs.h',d/'optiondefs.h')
shutil.copy2(up/'runtime/doc/options.txt',d/'options.txt')
shutil.copy2(up/'src/testdir/util/gen_opt_test.vim',d/'gen_opt_test.vim')
(d/'BOOT.EX').write_bytes(b'set nocompatible encoding=utf-8 nomore\r\ncd A:\\VG\r\nedit optiondefs.h\r\nbadd options.txt\r\nsource gen_opt_test.vim\r\n')
(d/'G.BAT').write_bytes(b'A:\\VG\\VIM.X -N -u NONE -i NONE -n -es -S A:\\VG\\BOOT.EX\r\n')
Path('E:/X68_DEV/shared/G.BAT').write_bytes(b'A:\\VG\\G.BAT\r\n')
print('Staged baseline generator in A:\\VG; guest command G')
