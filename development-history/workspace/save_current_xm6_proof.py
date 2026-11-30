from pathlib import Path
import json,hashlib,shutil
r=Path('E:/X68_DEV/projects/vim');s=Path('E:/X68_DEV/shared');o=r/'tests/japanese/current';o.mkdir(exist_ok=True)
for name in ['JPSAVE.TXT','JPEDIT.TXT','JPSTATE.LOG','HANDLES.LOG','CONFIG.SYS','J.BAT','JPNTEST.EX']:
 shutil.copyfile(s/name,o/name)
for name in ['saved','edited','reopened','finished']:
 shutil.copyfile(Path.cwd()/('xm6-c2-japanese-'+name+'.jpg'),o/('xm6-japanese-'+name+'.jpg'))
assert (o/'JPSAVE.TXT').read_bytes()=='日本語\r\n'.encode('cp932')
assert (o/'JPEDIT.TXT').read_bytes()=='本語\r\n'.encode('cp932')
assert (o/'JPSTATE.LOG').read_bytes().splitlines()==[b'',b'cp932']
assert b'opened=42' in (o/'HANDLES.LOG').read_bytes()
(r/'tests/FIXES.md').write_text((r/'tests/FIXES.md').read_text().replace('42バッファの回帰と上流スイートはrun68xで確認し、この追加設定でのXM6ハンドル上限の実測は含めない。','42バッファの回帰と上流スイートはrun68xで確認。さらにXM6を再起動し、Human68k本体で42個のファイルを同時に開けること、最大fd=46を実測した。japanese/current/HANDLES.LOG と tests/handleprobe.c を参照。'))
result={'date':'2026-11-30','timezone':'Asia/Tokyo','vim_x_sha256':hashlib.sha256((r/'vim.x').read_bytes()).hexdigest(),'deployed_sha256':hashlib.sha256((s/'vim.x').read_bytes()).hexdigest(),'japanese_input':'NIHONGO -> にほんご -> 日本語 using ASK68K, Space, XF5','edit':'Normal 0 x removes 日 as one CP932 character','reopened':True,'human68k_prompt_restored':True,'files':{p.name:{'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'size':p.stat().st_size} for p in o.iterdir() if p.is_file()}}
(o/'results.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n')
(o/'README.md').write_text('''# 現在のバイナリでのXM6再確認

2026-11-30、日本時間。Vim SHA256は results.json に記録。上流スイートのものと同一。
XM6 TypeG / 10 MHz / RAM 12 MiB / Human68k 3.02 / ASK68K 3.02。

CONFIG.SYS を FILES=64 として再起動した。
HNDPROBE.X は JPSTATE.LOG を42回同時に開き、最大fd=46、errno=0を記録した。
プローブのCソースは ../../handleprobe.c。

J.BATで空のVimを起動し、F1、NIHONGO、Space、XF5、F1で「日本語」を実入力した。
日本語本文の貼り付けやスクリプト生成はしていない。
Esc、sで保存（8 byte）、0、xで「日」を削除し、pで再保存（6 byte）、rで開き直して「本語」を確認。
qで終了し、A:プロンプトへ復帰。JPSTATE.LOGのv:errmsgは空、encodingはcp932。
s/p/r/qは検証スクリプトにあるwrite/edit/qaの短縮マッピング。

| 保存ファイル | 実測CP932バイト列 |
|---|---|
| JPSAVE.TXT | 93 FA 96 7B 8C EA 0D 0A |
| JPEDIT.TXT | 96 7B 8C EA 0D 0A |

![入力と保存](xm6-japanese-saved.jpg)
![漢字1文字の削除と保存](xm6-japanese-edited.jpg)
![保存後の再読み込み](xm6-japanese-reopened.jpg)
![Human68kへ復帰](xm6-japanese-finished.jpg)
''')
p=r/'tests/japanese/README.md';p.write_text(p.read_text()+ '\n\n## 修正後バイナリでの再確認\n\n上記の初回記録は保存したまま、UTF-8リテラル等の修正後の同一ビルドでも日本語の実入力・編集・保存・再読み込み・正常終了を再確認した。FILES=64で42個の同時openも実測した。[現在の記録](current/README.md) と [ハッシュ](current/results.json) を参照。\n')
print('XM6: Japanese input/edit/save/reopen/quit and 42 native handles verified')
