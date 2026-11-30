from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text()
needle="        elif filename=='test_let.vim':"
insert='''        elif filename=='test_filetype.vim':
            # This one test performs thousands of real filename matches.
            # Expose progress without changing any assertion or tested name.
            text=text.replace('    for i in range(0, len(names) - 1)\\n', "    for i in range(0, len(names) - 1)\\n      writefile([json_encode({'event': 'progress', 'detail': names[i]})], g:x68_events, 'a')\\n",1)
'''
assert needle in s
if "'event': 'progress'" not in s:
 s=s.replace(needle,insert+needle,1);p.write_text(s)
p=r/'tests/upstream_report.py';s=p.read_text().replace('移植確認15項目','移植確認16項目')
s=s.replace('Human68k の DOS 改行既定に合わせ、test_write_binary_file の win32 条件へ human68k を追加。CRLF の期待バイト列自体は上流のまま。platform-tests.patch に差分を保存。','Human68k の改行・権限属性・ファイル名制限・DOS シェルに合わせるフィクスチャ差分と、長い判定ループの進捗記録を platform-tests.patch に保存。assert の削除や失敗の無条件許可はしない。')
p.write_text(s)
for name in ['README.md','PORTING.md','tests/FIXES.md']:
 p=r/name;s=p.read_text().replace('15項目','16項目').replace('15 項目','16 項目').replace('既定の無進捗制限は180秒','既定の無進捗制限は600秒')
 p.write_text(s)
p=r/'tests/FIXES.md'
with p.open('a') as f:
 f.write('''
## 自動ファイル名とテスト用パス

フルパスを含む swap / backup (directory / backupdir の末尾 //) と view の名前は、
区切りを / にそろえ大文字小文字を正規化したパスの SHA-256 先頭64 bitを h に続ける。
18+3文字へ収め、通常の8.3短縮ではハッシュを切らない。回復・loadview も同じ名前を再計算する。
上流のバックアップ2関数と view の検証は、生成名を同じ規則で計算し、内容・カーソル・fold の assert を保持した。
16項目の make check に複数パスの swap 分離を含める。

実際のテストツリーはプロジェクト内 t に保持し、空いているドライブだけを一時 SUBST して、
Human68k の64バイトのディレクトリ予算をテストランナー自身が消費しないようにした。
既存ドライブは置き換えず、終了時には対象の一致を再確認して自分が作った割当だけを解除する。
セッションの長い作業名は global と option の組合せを保った短い一意名へ置換した。
ファイル種別判定の数千の反復には進捗イベントを付け、assert と入力名を一切変えない。
''')
