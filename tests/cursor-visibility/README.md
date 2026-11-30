# カーソル非表示の修正（2026-11-30）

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

XM6 TypeG 3.38 / EXPERT / 10MHz / RAM 12MiB / Human68k 3.02 / WindrvXM A:で確認。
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


## 混在する日本語の実入力による追加確認

全角文字・半角カナ・英数字を含む2行をXM6で実入力し、文字単位の移動と削除、境界での改行、保存・再読み込みを確認しました。移動後の点灯・消灯を連続撮影して通常の点滅を確認しています。[操作・保存結果・画面](mixed-input/README.md)を参照してください。追加のソース修正はありません。
