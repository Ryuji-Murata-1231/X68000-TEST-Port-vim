# 既定バックアップ拡張子でのE509修正とXM6再確認

確認日: 2026-11-30（日本時間）。**修正・再ビルド・配置済み。backupextの回避設定なしでXM6の日本語2行の検索置換・Undo・Redo・保存・再読み込みが成功した。**

修正版のSHA256: `93de591254edf4f6cd32637cb914569b099a2b49b2af7a618985fbeaefb4843d`。プロジェクトのvim.xと共有先vim.xの一致を確認した。Vim 9.2.1428 / elf2x68k Newlib / MC68000。

## E509の原因と修正

`buf_modname()` のshortname処理が、拡張子を切り詰める条件で異なる基準の位置を混ぜていた。

~~~diff
- else if ((int)(ptrlen - (e - retval)) + extlen > 4)
+ else if ((int)(ptrlen - (e - ptr)) + extlen > 4)
~~~

`ptrlen` はパスを除いたファイル名の長さ。`e`は拡張子のドット、`retval`はパス全体の先頭、`ptr`はファイル名部分の先頭である。絶対パスでは `(e - retval)` にディレクトリの長さまで含まれ、拡張子の長さ判定が正しく働かなかった。

例えば `OUT.TXT` と既定の `backupext=~`、shortname有効の場合、正しい結果は `OUT.TX~`（拡張子3バイト）。修正前は `A:\JPNOMAP\OUT.TXT~` のように拡張子4バイトの名前を生成し、Human68kでバックアップを作成できずE509になった。`.bak`はドットから始まる別の分岐なので、前回の回避設定では通った。

これはX68000で実装不能な機能ではなく、上流から継承した名前計算の不具合がHuman68kの拡張子制限によって表面化したもの。既定backupextを変更せずに計算を修正した。`prepare.py`に変換を追加し、生成先 `build/src/fileio.c` と配布差分 `patches/vim-x68k.patch` に反映した。取得原本 `E:\X68_DEV\sources\vim` は変更しない。最小の差分は `backup-default.patch`。

修正前のvim.xはbefore.xとして保存。run68xではWindows側が不正な4バイト拡張子も受け入れるため、書き込みの終了コードだけではこの不具合を検出できなかった。今回の回帰テストは実際のバックアップ名と旧本文を確認する。

## 回帰テストと関連上流テスト

`tests/check.py` に `backup_default` を追加。既定の `backupext=~`、shortname、writebackupをassertし、絶対パスの拡張子0・1・2・3バイトとbackupcopy=auto/yes/noの計12組合せで、通常の `:write` による本文更新、バックアップ名、旧本文を照合した。この回帰試験だけは生成物を調べるため `backup` を有効にしている。下記のXM6試験は `nobackup` / `writebackup` の既定状態である。

- 修正前: 終了コード17。3モードとも `three.txt~` を生成し、期待する `three.tx~` が存在しない。before-check.log、before-errors.txt、before-names.txtに保存。
- 修正後: `make check` 終了コード0、19項目すべてPASS。空の専用フィクスチャからの結果をafter-check.log、after-names.txt、check-results.jsonへ保存。回帰テストの実スクリプトはregression.ex。
- `make -j6` と `make deploy` 成功。build.log、deploy.logに保存。
- 関連上流5ファイル（test_backup、test_writefile、test_undo、test_ex_undo、test_substitute）を修正版で実行。全ファイル終了コード0。関数ごとのPASS/SKIP数と理由はresults.json、全イベントはupstream/attempts.json、生ログと適応差分はupstream/に保存。

関連上流テストの再実行:

~~~sh
python3 tests/backup-default/run_related.py --jobs 4 --timeout 600 test_backup test_writefile test_undo test_ex_undo test_substitute
~~~

run_related.pyは既存upstream_tests.pyの出力先だけを今回のディレクトリへ変え、同じランナー・適応処理を利用する。過去の全323ファイルの結果は上書きしていない。今回、全件の `make test` は再実行していないため、以前の全件結果を新バイナリの全件結果とは扱わない。

## XM6で回避設定なしの実入力試験

XM6 TypeG 3.38 / EXPERT / 10MHz / RAM 12MiB / Human68k 3.02 / ASK68K 3.02。A:はWindrvXMの `E:\X68_DEV\shared`。新規ディレクトリJPE509を作り、起動前にはOUT.TXTが存在しない状態から始めた。前回の `.bak` 設定はセッション内だけなので、新規起動へ引き継がれない。

実際に使用したY.BATをxm6/へ保存した。

~~~text
VIM.X -u NONE -i NONE -n -w A:\JPE509\KEYS.LOG --cmd "set nocompatible encoding=cp932 fileencoding=cp932 fileformat=dos showmode ruler nomore" A:\JPE509\OUT.TXT
~~~

初期化スクリプト、マッピング、autocmd、入力キースクリプト、貼り付けは使わない。`-w` は実キーの出力記録であり、入力を再生する `-s` ではない。起動後 `:set bex?` を通常のキーで入力し、画面の `backupext=~` を確認した。これは設定値の照会のみで、backupext、backupcopy、backup、writebackupを変更する入力は一切していない。起動時の文字コード・改行・表示設定以外は既定である。

![既定のbackupextを照会](xm6/xm6-e509-default-bex.jpg)

1. `i` → F1でASK68Kオン → `N I H O N G O` → Spaceで「日本語」→ XF5で確定。Returnで改行し、同じ操作で2行目の「日本語」を新規入力。F1オフ、EscでNormalへ移り、通常の `:w` で新規保存した。
2. `/` → F1 → `N I H O N G O` → Space → XF5 → F1 → Returnで `/日本語` を実入力・検索。末尾から1行目1列へ移り、通常の `n` で2行目1列へ移動した。
3. `:%s/` の後、ASK68Kで検索語「日本語」を改めて新規入力・変換・確定。`/` の後、ASK68Kで `K O K U G O` →「こくご」→ Spaceで「国語」→ XF5で確定。F1オフ、`/g` とReturnで `:%s/日本語/国語/g` を実行。検索履歴やレジスタを引用していない。
4. 通常の `:w` で上書き保存。**E509は発生せず2L, 12B written。** `:w!`、`.bak`設定、バックアップ無効化は使わない。
5. `u` を1回 →「日本語」2行へ復元 → 通常の `:w` で16バイトを保存。
6. Ctrl-Rを1回 →「国語」2行へ復元 → 通常の `:w` で12バイトを保存。
7. 通常の `:e` でファイルを再読み込み。「国語」2行と2L, 12Bを確認し、そのバッファをもう一度通常の `:w` で保存。最後に `:q` でHuman68kへ正常復帰した。

![2行目の本文を実入力](xm6/xm6-e509-body-reading2.jpg)
![検索語の読みを実入力](xm6/xm6-e509-search-reading.jpg)
![検索した1行目](xm6/xm6-e509-search-first.jpg)
![nで検索した2行目](xm6/xm6-e509-search-next.jpg)
![置換対象の読みも実入力](xm6/xm6-e509-substitute-reading.jpg)
![置換語の読みを実入力](xm6/xm6-e509-replacement-reading.jpg)
![置換語を漢字変換](xm6/xm6-e509-replacement-conversion.jpg)
![全置換コマンド](xm6/xm6-e509-substitute-command.jpg)
![既定設定の上書き保存が成功](xm6/xm6-e509-replaced-saved.jpg)
![Undo後の上書き保存](xm6/xm6-e509-undo-saved.jpg)
![Redo後の上書き保存](xm6/xm6-e509-redo-saved.jpg)
![再読み込み](xm6/xm6-e509-reopened.jpg)
![再読み込み後の再保存](xm6/xm6-e509-reopened-saved.jpg)
![正常終了](xm6/xm6-e509-finished.jpg)

## 保存内容の全バイト照合

各段階でXM6の保存完了後のOUT.TXTをホスト側で証拠コピーし、CP932/CRLFの期待値と完全一致することを確認した。ホストから本文を生成・書き戻す操作はしていない。

| ファイル | 状態 | 内容（各行CRLF） | バイト数 |
|---|---|---|---:|
| N01.TXT | 日本語を新規実入力して保存 | 日本語／日本語 | 16 |
| N02.TXT | 検索置換して上書き保存 | 国語／国語 | 12 |
| N03.TXT | Undoして上書き保存 | 日本語／日本語 | 16 |
| N04.TXT | Redoして上書き保存 | 国語／国語 | 12 |
| N05.TXT | 再読み込みして再保存 | 国語／国語 | 12 |
| OUT.TXT | 最終保存結果 | 国語／国語 | 12 |

N01=N03、N02=N04=N05=OUTの完全一致を確認。KEYS.LOGの全78バイトも期待する実コマンド列と一致し、回避設定・強制保存・マッピング定義が含まれないことを確認した。Esc直後のVim内部イベント `80 FD 35`（K_IGNORE）1個は生記録を保持し、照合時のみ除外。KEYS-readable.txtで可視化した。画面22枚、起動バッチ、保存ファイル、キー記録をxm6/に保存した。

`python verify.py` は保存済み証拠の再照合のみを行い、XM6へ入力しない。6ファイルの全バイト、実キー列、バッチ、画面数、19項目の移植テスト結果、上流5ファイルの全関数完了・エラーなし・理由付きSKIPをassertし、results.jsonを生成する。

検証範囲はこのXM6・IME・共有ドライブでの短いCP932の2行。改行をまたぐ正規表現、長文、別のIME、物理実機の試験は含まない。前回の回避設定付きの結果は [修正前の記録](../japanese/no-mapping/README.md) として保持した。
