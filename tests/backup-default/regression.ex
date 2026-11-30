set nomore
call assert_equal('~', &backupext)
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
call writefile(glob('bdef/*/*', 0, 1), 'bdef-names.txt')
if len(v:errors)
 call writefile(v:errors,"errors.txt")
 cquit 17
endif
qa!
