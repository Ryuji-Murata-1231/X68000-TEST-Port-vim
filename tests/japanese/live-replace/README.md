# XM6：実入力した複数行の日本語で検索置換・Undo・Redo・保存

確認日: 2026-11-30（日本時間）。XM6 の空バッファに日本語3行を新しく実入力し、異なる行の検索、一括置換、Undo、Redo、保存、再読み込みにすべて成功しました。Vim 本体の修正・再ビルドはありません。

## 環境と実入力

XM6 TypeG 3.38、EXPERT、10 MHz、RAM 12 MB、Human68k 3.02、ASK68K 3.02 / X68K.DIC。Vim 9.2.1428、Newlib、encoding/fileencoding=cp932、fileformat=dos。プロジェクトと共有先の `vim.x` は上流テストに合格した同一バイナリです。SHA256 は `c2e520f1016e1cab8ecdb00c5a7e3c19c42981e92adfd75d5e258218474d83d6`。

Human68k から `U.BAT` を起動。`INIT.EX` は新規の空バッファに `A:\JPUNDO\OUTPUT.TXT` という名前を付け、文字コードを設定して Insert モードにします。起動時に出力ファイルは存在せず、本文を読み込む処理はありません。

![開始時の空バッファ](xm6-redo-empty.jpg)

1. F1 で ASK68K をオンにし、XM6 内蔵ソフトウェアキーボードで `N I H O N G O` を1文字ずつクリック。「にほんご」を Space で「日本語」に変換し、XF5 で確定。
2. Return で改行し、2行目でも `N I H O N G O`、Space、XF5 で「日本語」を実入力。
3. 再び Return で改行し、3行目は `K A N A`、XF5 で「かな」をひらがなのまま確定。
4. F1 で ASK68K をオフ、Esc で Normal モードへ移動。

改行中も ASK68K はオンでした。本文の貼り付け、用意済み本文ファイル、キースクリプト、本文挿入用の Vim script は使用していません。今回の試験中に新しく入力した3行です。

![1行目の変換](xm6-redo-conversion1.jpg)

![2行目の読み](xm6-redo-reading2.jpg)

![3行目の読み](xm6-redo-reading3.jpg)

![入力完了](xm6-redo-input.jpg)

入力直後の本文は次の3行、CP932/CRLF で22バイトです。

```text
日本語
日本語
かな
```

## 検索置換・Undo・Redo

1. 3行目から `/日本語`、Return を実行。先頭へ折り返し、1行目のバイト列位置1に一致しました。
2. `n` を実行。2行目のバイト列位置1にある次の一致へ移動しました。
3. `:%s/日本語/国語/g`、Return を実行。1・2行目の2か所が「国語」になり、3行目の「かな」はそのままです。本文は18バイト。
4. `u` を1回実行。2か所とも「日本語」に戻り、実入力直後の本文22バイトに完全一致しました。
5. Ctrl-R を1回実行。2か所とも「国語」に戻り、一括置換直後の18バイトに完全一致しました。Ctrl は入力後に解除しました。

![検索コマンド](xm6-redo-search-command.jpg)

![次の一致へ移動](xm6-redo-search-next.jpg)

![一括置換コマンド](xm6-redo-replace-command.jpg)

![置換後](xm6-redo-replaced.jpg)

![1回のUndo後](xm6-redo-undone.jpg)

![1回のRedo後](xm6-redo-redone.jpg)

## 保存・再読み込み

1. Redo 後に `:write`、Return を実行。`A:\JPUNDO\OUTPUT.TXT` に保存し、画面の `3L, 18B written` を確認。
2. `:edit! ++enc=cp932 A:\JPUNDO\OUTPUT.TXT`、Return で開き直し、画面の `3L, 18B` と本文を確認。
3. 再読み込み後の本文も記録し、保存ファイル・置換直後・Redo 後とバイト単位で一致することを確認。
4. `:qa!`、Return で Human68k の `A:\>` へ正常に復帰。

![保存成功](xm6-redo-saved.jpg)

![保存結果の再読み込み](xm6-redo-reopened.jpg)

![正常終了](xm6-redo-finished.jpg)

最終保存内容は次の3行です。全行末（最終行を含む）は CRLF、文字コードは CP932、BOM はありません。

```text
国語
国語
かな
```

## 記録と照合結果

|記録|段階|行・バイト列位置（1始まり）|本文のバイト数|Undo番号|modified|
|---|---|---|---:|---:|---:|
|IS01|空バッファ|1,1|2（診断コピーのCRLFのみ）|0|1|
|IS02|実入力直後|3,3|22|1|1|
|IS03|最初の検索一致|1,1|22|1|1|
|IS04|次の検索一致|2,1|22|1|1|
|IS05|2行の一括置換後|2,1|18|2|1|
|IS06|Undo後|1,1|22|1|1|
|IS07|Redo後|1,1|18|2|1|
|IS08|保存後|1,1|18|2|0|
|IS09|再読み込み後|1,1|18|3|0|

全9段階で encoding/fileencoding は cp932、fileformat は dos、`v:errmsg` は空です。終了時のエラーも空でした。IS01 の modified=1 は空バッファに fileencoding を設定したためで、本文は空です。Undo後の modified=1 は、実入力した本文自体がまだ未保存のためです。

`INIT.EX` の `v` は本文を変更せず `getline()` とカーソル位置等を記録します。`f` / `s` は検索・置換コマンドの入力短縮、`w` / `r` / `q` は保存・再読み込み・終了コマンドの入力短縮です。これらには Return を含めず、表示を確認してからソフトウェアキーボードの Return を別途クリックしました。設定中の日本語は検索・置換コマンド文字列だけです。本文を直接生成・挿入する処理はありません。Undo の `u` と Redo の Ctrl-R は通常の Vim 操作です。

実使用した `U.BAT`、`INIT.EX`、全9段階の本文、`META.LOG`、`EXIT.LOG`、`OUTPUT.TXT`、画面17枚を保存しました。`verify.py` が期待する本文・カーソル位置・行数・Undo番号・modified・文字コード・改行設定・エラー・保存結果と同一バイナリを照合し、`results.json` に結果と証跡の SHA256 を記録します。このディレクトリで `python -X utf8 verify.py` を実行すると保存済み証跡を再検証できます。ゲスト操作は再実行せず、バイナリ照合は元の E:\X68_DEV 配置を参照します。

今回の対象は上記の短い日本語3行と ASK68K の構成です。上流テストスイートの再実行は行っていません。
