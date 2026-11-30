set showmode
autocmd InsertLeave * call writefile([getline(1)], 'A:\KEYTEST.TXT') | qall!
