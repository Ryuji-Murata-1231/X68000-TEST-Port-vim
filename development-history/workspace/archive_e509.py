from pathlib import Path
import shutil
import hashlib
import difflib

cwd=Path(__file__).resolve().parent
p=Path('E:/X68_DEV/projects/vim')
d=p/'tests/backup-default'
jp=d/'xm6'
assert not jp.exists()
jp.mkdir()
shared=Path('E:/X68_DEV/shared')
for source in (shared/'JPE509').iterdir():
    assert source.is_file()
    shutil.copy2(source,jp/source.name)
shutil.copy2(shared/'Y.BAT',jp/'Y.BAT')
for source in cwd.glob('xm6-e509-*.jpg'):
    shutil.copy2(source,jp/source.name)
shutil.copy2(cwd/'e509-README.md',d/'README.md')
shutil.copy2(cwd/'verify_e509.py',d/'verify.py')
for source,name in [('bdef-names.txt','after-names.txt'),('backup_default.ex','regression.ex')]:
    shutil.copy2(p/'tests/work'/source,d/name)
shutil.copy2(p/'tests/results.json',d/'check-results.json')
current=(p/'build/src/fileio.c').read_text(encoding='utf-8')
needle='ptrlen - (e - ptr)'
assert current.count(needle)==1
old=current.replace(needle,'ptrlen - (e - retval)',1)
(d/'backup-default.patch').write_text(''.join(difflib.unified_diff(old.splitlines(True),current.splitlines(True),fromfile='before/src/fileio.c',tofile='after/src/fileio.c')),encoding='utf-8')
expected='93de591254edf4f6cd32637cb914569b099a2b49b2af7a618985fbeaefb4843d'
for binary in [p/'vim.x',shared/'vim.x']:
    actual=hashlib.sha256(binary.read_bytes()).hexdigest()
    assert actual==expected
    print(binary,actual)

f=p/'README.md'
text=f.read_text(encoding='utf-8')
line=next(s for s in text.splitlines() if s.startswith('- XM6のマッピングなし実入力試験で、既定のバックアップ拡張子'))
new=('- 既定の `backupext=~` で上書き保存がE509になるバックアップ名の計算を修正しました。'
     'XM6で回避設定・マッピングなしの日本語実入力、検索置換、Undo/Redo、通常の `:w`、再読み込みを再確認しました。'
     '`.bak`への変更は不要です。[原因・修正・回帰テスト・XM6証拠](tests/backup-default/README.md) を参照してください。')
text=text.replace(line,new)
text=text.replace('移植確認18項目','移植確認19項目')
text=text.replace('`make check` は別途18項目すべて成功しました。','バックアップ名生成の修正後の `make check` は19項目すべて成功しました。')
needle='元の161失敗・1未完了の計162ファイルを個別照合し、現在はPASS=157, SKIP=5です。'
assert needle in text
text=text.replace(needle,needle+'\n\n全323ファイルの結果はE509修正前のバイナリ（SHA256 `c2e520f1…`）での記録です。'
                  'E509修正後のバイナリ（`93de5912…`）では `make check` 19項目と関連上流5ファイルを再実行し成功しました。'
                  '全件の `make test` は今回再実行していません。[追加検証](tests/backup-default/README.md) を参照してください。')
f.write_text(text,encoding='utf-8')

for relative,link in [('tests/japanese/README.md','../backup-default/README.md'),('tests/XM6.md','backup-default/README.md')]:
    f=p/relative
    text=f.read_text(encoding='utf-8')
    text+='\n## 既定backupextのE509修正後の再確認\n\n'
    text+=('2026-11-30、バックアップ名の拡張子切り詰めを修正し、既定の `backupext=~` のまま新規起動しました。'
           '本文2行・検索語・置換語をASK68Kで新規実入力し、検索、全行置換、Undo、Redo、通常の `:w`、再読み込み、'
           '再保存、正常終了に成功しました。E509・強制保存・回避設定・マッピングはなく、6保存ファイルと実キー列を完全照合しました。'
           f'[原因・修正・画面22枚・生データ]({link}) を参照してください。前節のPASS_WITH_SETTINGは修正前の記録です。\n')
    f.write_text(text,encoding='utf-8')

f=p/'tests/japanese/no-mapping/README.md'
text=f.read_text(encoding='utf-8')
first,rest=text.split('\n',1)
text=first+'\n\n> この文書は修正前バイナリの記録です。その後E509の原因を修正し、既定backupextのまま再試験に成功しました。'
text+='[修正後の結果](../../backup-default/README.md)を参照してください。\n'+rest
f.write_text(text,encoding='utf-8')

f=p/'tests/FIXES.md'
text=f.read_text(encoding='utf-8')
text+='\n## 既定backupextのE509修正（追加）\n\n'
text+=('絶対パスのbuf_modnameがbasename長からパス全体基準のドット位置を引き、拡張子を切り詰めず `OUT.TXT~` を生成していました。'
       '`ptrlen - (e - retval)` を `ptrlen - (e - ptr)` に修正し、Human68kで扱える `OUT.TX~` を生成します。'
       '既定backupextは変更していません。prepare.pyと生成差分へ反映し再ビルド・deploy済みです。'
       '修正前はbackupcopy 3モードで不正名を再現、修正後は12組合せの回帰検証を含むmake check 19項目と関連上流5ファイルが成功しました。'
       'XM6でも回避設定・マッピングなしで日本語本文と検索・置換語を実入力し、通常保存、Undo/Redo、再読み込みまで成功しました。'
       '[原因・証拠・検証範囲](backup-default/README.md) を参照してください。\n')
f.write_text(text,encoding='utf-8')
print('Archived default-backup fix and XM6 validation:',d)
