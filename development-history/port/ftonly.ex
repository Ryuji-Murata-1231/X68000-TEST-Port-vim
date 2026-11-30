set nomore
source E:/X68_DEV/sources/vim/runtime/autoload/dist/ft.vim
call writefile(['loaded'], 'ftonly.txt')
call dist#ft#DetectFromName()
call writefile(['called'], 'ftonly.txt', 'a')
qa!
