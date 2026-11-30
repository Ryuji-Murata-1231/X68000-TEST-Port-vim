from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/check.py');s=p.read_text();needle="call assert_equal('日本語の編集',getline(1))"
tests=r'''
" CP932 0x83,0x5c is one character: a literal backslash must skip its trail.
call assert_equal(-1,match('ソ','\\'))
call assert_equal(2,match('ソ\','\\'))
call assert_equal(2,match('ソA','\ca'))
call assert_equal(1,match('ｶx','x'))
call assert_equal('ソ',matchstr('beforeソafter','ソ'))'''
assert needle in s;s=s.replace(needle,needle+tests,1);p.write_bytes(s.encode('utf-8'))
