from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/check.py';s=p.read_text();anchor="(WORK/'input.c').write_bytes"
pos=s.index(anchor)
s=s[:pos]+'''ex('handles',r\'''set directory=.
let v:errmsg=''
for i in range(42)
 enew!
 call setline(1, ['buffer '.i])
 preserve
 call assert_notequal('', swapname(bufnr()))
endfor
call writefile(['all descriptors open'], 'handles.out')
call assert_equal('',v:errmsg)
%bwipeout!
\''',enable_swap=True)
assert (WORK/'handles.out').read_bytes()==b'all descriptors open\\n'

'''+s[pos:]
p.write_text(s)
p=Path('E:/X68_DEV/shared/CONFIG.SYS');original=p.read_bytes();(r/'tests/japanese/CONFIG-before-files64.SYS').write_bytes(original)
p.write_bytes(original.replace(b'FILES = 30',b'FILES = 64'))
(r/'tests/japanese/CONFIG-files64.SYS').write_bytes(p.read_bytes())
p=r/'tests/upstream_report.py';s=p.read_text().replace('子 Vim は毎回最新ビルド。','親子 Vim は実行開始時に固定した同一バイナリ。').replace('assert の削除や失敗の無条件許可はしない。','OS依存の期待値変更、メモリ内で同等条件を検査する追加ケースは FIXES.md に根拠を記載。失敗の無条件許可はしない。');p.write_text(s)
