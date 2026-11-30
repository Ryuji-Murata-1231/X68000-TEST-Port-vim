set nomore
call writefile([&encoding, string(strchars(getline(2))), string(str2list(getline(2))), string(strchars('二行目')), string(str2list('二行目')), string(match(getline(2),'二行目')), string(match(getline(2),'行')),string(match(getline(2),'二'))],'debug.txt')
set regexpengine=1
%s/二行目/保存確認/
call writefile(v:errors,'errors2.txt')
qa!
