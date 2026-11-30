from pathlib import Path
import shutil
import sys

p=Path('E:/X68_DEV/projects/vim')
if '--fix' not in sys.argv:
    evidence=p/'tests/backup-default'
    evidence.mkdir(exist_ok=True)
    shutil.copy2(p/'vim.x', evidence/'before.x')
    f=p/'tests/check.py'
    s=f.read_text(encoding='utf-8')
    needle="ex('backup',r'''"
    assert s.count(needle)==1
    addition="""# Absolute paths must leave room for the default '~' in a 3-byte extension.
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

"""
    assert 'backup_default' not in s
    f.write_text(s.replace(needle,addition+needle),encoding='utf-8')
else:
    f=p/'prepare.py'
    s=f.read_text(encoding='utf-8')
    needle="f=f[:a]+part+f[b:]\nf=f.replace('vim_rename"
    assert s.count(needle)==1
    replacement="""# ptrlen is relative to the basename, not the complete path. With an
# absolute path the upstream subtraction mixed those coordinate systems,
# allowing e.g. OUT.TXT~ (four extension bytes) on Human68k.
needle='ptrlen - (e - retval)'
assert part.count(needle)==1
part=part.replace(needle, 'ptrlen - (e - ptr)', 1)
f=f[:a]+part+f[b:]
f=f.replace('vim_rename"""
    f.write_text(s.replace(needle,replacement),encoding='utf-8')
print('Updated regression' if '--fix' not in sys.argv else 'Updated reproducible source transformation')
