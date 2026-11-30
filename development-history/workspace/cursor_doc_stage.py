from pathlib import Path
import shutil,json,hashlib
p=Path('E:/X68_DEV/projects/vim');o=p/'tests/cursor-visibility'
shutil.copy2(p/'tests/results.json',o/'check-results.json')
result=json.loads((o/'check-results.json').read_text());assert result['count']==23
release={'vim_x_sha256':hashlib.sha256((p/'vim.x').read_bytes()).hexdigest(),'runtime_sha256':{n:hashlib.sha256((p/'runtime'/n).read_bytes()).hexdigest() for n in ['syntax/help.vim','syntax/helpcode.vim','filetype.vim']}}
assert result['vim_x_sha256']==release['vim_x_sha256']
(o/'release.json').write_text(json.dumps(release,indent=2)+'\n',encoding='utf-8')
text='''# カーソル非表示の修正（2026-11-30）

## 原因と修正

Human68kのカーソル表示制御をVimの端末定義に逆向きに登録していた。
prepare.py内のbuiltin_x68kで、不可視にするt_vi/KS_VIへ表示命令、
通常表示に戻すt_ve/KS_VEへ非表示命令を設定していた。
そのため、再描画中だけカーソルが現れ、入力待ちで消える。終了時にも非表示を出力していた。

| 端末機能 | 修正前 | 修正後 |
|---|---|---|
| t_vi: 一時的に隠す | ESC [ > 5 l（表示） | ESC [ > 5 h（非表示） |
| t_ve: 表示へ戻す | ESC [ > 5 h（非表示） | ESC [ > 5 l（表示） |

対応の根拠は公式run68xの[IOCS OS_CURON/OS_CUROF実装](https://github.com/kg68k/run68x/blob/master/src/iocscall.c)
および[DOS CONCTRL実装](https://github.com/kg68k/run68x/blob/master/src/doscall.c)。
取得済みの同じソースでも確認した。パッチはpatches/vim-x68k.patchに再生成される。
ユーザーのvimrcや表示設定に回避策を追加しない。通常のハードウェア点滅は残る。
描画中は一時的に隠し、入力を待つ位置では表示に戻すというVim本来の動作を維持する。

修正前バイナリはbefore.x、before.json、端末定義を生成したソースはbefore-prepare.py。
修正版のハッシュとランタイムはrelease.json。make deployの記録はdeploy.log。

## 自動回帰試験

tests/cursor_check.pyをmake checkへ追加し、全23項目が終了コード0で成功した。
テストはX68000用vim.xをrun68xで通常画面モード起動し、実際に読み込まれた
t_vi/t_veと、挿入・移動・コマンド入力・Ctrl+L再描画・終了時の出力を確認する。
Ex専用モードでは端末定義を初期化しないので、この試験には使用しない。

before-caps.json / before-result.jsonで逆の登録と最後の非表示命令を再現。
after-caps.json / after-result.jsonでは正しい登録と最後の表示命令を確認した。
consoleは出力バイト列の根拠であり、run68xはハードウェアの点滅を検証するものではない。
全323ファイルのmake testは今回再実行していない。

## XM6による表示確認

確認結果を作業完了時に追記する。
'''
(o/'README.md').write_text(text,encoding='utf-8',newline='\n')
t=p/'README.md';s=t.read_text(encoding='utf-8').replace('移植確認22項目','移植確認23項目');needle='## ランタイムと設定';note='''カーソルの表示・非表示命令が逆になっていた端末定義を修正しました。
通常の点滅カーソルを使用できます。[原因・回帰テスト・XM6確認](tests/cursor-visibility/README.md)を参照してください。

''';assert needle in s;s=s.replace(needle,note+needle);t.write_text(s,encoding='utf-8',newline='\n')
t=p/'PORTING.md';s=t.read_text(encoding='utf-8');s+='''
## カーソルの表示制御

Human68kのESC[>5hは非表示、ESC[>5lは表示です。t_vi/t_veの逆登録を修正しました。
描画中は非表示、入力待ちは表示に戻し、通常のハードウェア点滅は維持します。
[修正と検証記録](tests/cursor-visibility/README.md)を参照してください。
''';t.write_text(s,encoding='utf-8',newline='\n')
print('Cursor fix documented; final binary',release['vim_x_sha256'])
