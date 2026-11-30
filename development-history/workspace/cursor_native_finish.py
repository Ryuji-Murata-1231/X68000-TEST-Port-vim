from pathlib import Path
import json,shutil,hashlib,re
p=Path('E:/X68_DEV/projects/vim');o=p/'tests/cursor-visibility'; w=Path(__file__).resolve().parent
native='''XM6 TypeG 3.38 / EXPERT / 10MHz / RAM 12MiB / Human68k 3.02 / WindrvXM A:で確認。
ソフトウェアキーボードから通常の `vim` を入力し、起動オプション・ユーザー設定・
マッピングの回避策を使用していない。

- 修正前: 通常起動と挿入モードの入力待ちでカーソルが消える状態を再現。
  before-started / before-insertの画面を保存した。
- 修正後: 開始画面の左上で白いカーソルが点灯することを確認。
  `i`から `ab`、改行、`a`を実入力し、2行目の入力位置へカーソルが追従した。
  EscでNormalモードへ戻り、`k` / `l`による1行2桁への移動でも点灯を確認。
- Ctrl+Lで再描画し、`:h`でヘルプを表示。ヘルプの入力待ち位置でもカーソルが点灯した。
  `:q`で編集画面へ戻り、元の1行2桁位置でカーソルが戻ることを確認。
- 検証用に入力した内容を `u`で取り消し、`:qa`で終了。Human68kプロンプトへ復帰した。

点滅の消灯側を撮ると白いブロックが写らないため、点灯側の画面も保存した。
点滅による一時的な消灯と、修正前の「表示命令が非表示になる」不具合を区別している。
終了時の表示命令は自動試験のafter.console / after-result.jsonでも確認できる。

![修正前の挿入モード](xm6-cursor-before-insert.jpg)
![通常起動で点灯](xm6-cursor-after-started.jpg)
![文字入力位置で点灯](xm6-cursor-after-insert.jpg)
![改行後の入力位置](xm6-cursor-after-newline.jpg)
![Normalモードへ復帰](xm6-cursor-after-normal.jpg)
![移動先で点灯](xm6-cursor-after-move.jpg)
![ヘルプのカーソル](xm6-cursor-after-help.jpg)
![ヘルプを閉じて編集画面へ復帰](xm6-cursor-after-help-return.jpg)
![正常終了](xm6-cursor-after-finished.jpg)
'''
t=o/'README.md';s=t.read_text(encoding='utf-8');assert '確認結果を作業完了時に追記する。' in s
for file in w.glob('xm6-cursor-*.jpg'):shutil.copy2(file,o/file.name)
s=s.replace('確認結果を作業完了時に追記する。',native)
for image in re.findall(r'!\[[^\]]*\]\(([^)]+)\)',s):assert (o/image).is_file(),image
t.write_text(s,encoding='utf-8',newline='\n')
release=json.loads((o/'release.json').read_text())
for binary in [p/'vim.x',Path('E:/X68_DEV/shared/vim.x')]:assert hashlib.sha256(binary.read_bytes()).hexdigest()==release['vim_x_sha256']
for n,h in release['runtime_sha256'].items():assert hashlib.sha256((Path('E:/X68_DEV/shared/VIM')/n).read_bytes()).hexdigest()==h
assert json.loads((o/'check-results.json').read_text())['count']==23
print('Native screenshots archived; final deployment hashes and checks verified')
