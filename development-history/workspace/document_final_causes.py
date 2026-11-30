from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/FIXES.md';s=p.read_text();s=s.replace('Vim本体はUTF-8を仮定するため `-finput-charset=UTF-8 -fexec-charset=UTF-8` を明示し、全オブジェクトを再構築する。','Vim本体はUTF-8を仮定する。通常の `-fexec-charset=UTF-8` より後へ elf2x68k の既定 specs が CP932 を追加するため、専用 `vim-utf8.specs` の cc1_options で最後に UTF-8 を指定し、全オブジェクトを再構築する。新しい逆アセンブルでは E2 80 A6 を確認した。')
s += '''

## ファイルハンドル不足と深い辞書比較

`Test_splitkeep_options` は21回の幾何配置ループで変更済みのバッファを保持する。
run68x の `FILE_MAX=20` に達するとスワップに続き `events.jsonl` / `test.log` も開けず、
終了コード0でも完了イベントが欠落していた。Newlib の `OPEN_MAX` は64であり、
専用 run68x も64へ揃える。実際の Human68k では共有先 CONFIG.SYS を `FILES=64` とする。
元の設定は japanese/CONFIG-before-files64.SYS に保存した。OS上実装不能の扱いにはしない。
42個の変更済みバッファとスワップを同時保持したままログを作成する回帰チェックを追加した。
修正後のウィンドウケースは関数ごとの初期状態で、元の21回すべてを実行する。

`Test_deep_nested_listdict_compare` は legacy / def / Vim9 script の3方式を独立したケースにした。
Vim9 script では999〜1002段の辞書の型推論により、各子辞書へ入れ子の型情報の複製が生じ、
値本体に加えて二次的に大きなメタデータを確保する。実行中のヒープ終端0xC00000と
mallocの確保量7,558,712バイトを確認し、E41の実メモリ不足を特定した。
Vim9 script の4つの受け取り変数に、生成関数の戻り値と同じ `dict<any>` を明示する。
元の999/1000/1001/1002段の値と比較assertはすべて保持し、3方式とも成功した。

`Test_vimgrep_without_swap_file` の子起動は親Vimを常駐させずホストが直接駆動する。
同一のHuman68k vim.x、上流GetVimCommand相当の引数、元のXscriptで実行し、
終了コード0とXresultの `done` を親のテストへ渡す。
12 MiBを2つのVim、syntax、複数検索バッファで同時消費することを避ける。
standalone-vimgrep-srcN.json に引数・バイナリハッシュ・保存バイト列を残す。
ホスト版Vimを実行結果の代用には用いない。

## テストの初期状態とOS依存の期待値

- `Test_autocmd_bufunload_avoiding_SEGV_02` は以前のバッファ番号に依存していた。
  同じ上流コミットから作成した未改変Windows版でも、独立実行ではE517でなくE937になる。
  予約したバッファ番号に揃え、ロック中バッファのE937と、対象の生存を検証する。
  根拠は logs/autocmd-host-reference.log。OSの実装不能を意味するスキップではない。
- 拡張子なし短縮名のバックアップではHuman68kの既存shortname処理がドットを挿入する。
  書き込みエラー試験は短いファイル名と、その実際のバックアップ規則で同じ保護内容を検査する。
- quickfixのメモリ失敗注入は `grepprg=cat.x` にして外部コマンド経路を実行する。
  既定のinternal grepでは注入箇所を通らない。元のE342の期待値は維持する。
- ウィンドウは関数ごとの初期状態で実行する。Insert補完は通常ケースを元の順序のまま実行し、
  12 MiBの大きなタイムアウト試験のみ独立したプロセスへ分ける。
'''
p.write_text(s)
p=r/'tests/upstream_report.py';s=p.read_text().replace('移植確認17項目。','移植確認18項目。');p.write_text(s)
p=r/'PORTING.md';s=p.read_text()+'''
## 同時オープン数とコンパイラ文字集合

多数の変更済みバッファを保持する場合は Human68k CONFIG.SYS に `FILES=64` を指定し、再起動する。
既定の小さなハンドル数ではスワップと保存先を開けなくなる。Newlibおよび専用run68xの上限は64。
設定例と変更前設定は tests/japanese に保管している。

elf2x68k の既定 specs は実行文字集合 CP932 を後置する。Vimの内部UTF-8リテラルには
vim-utf8.specs を使う。ABI等の他の既定 specs は維持する。実行時の既定 encoding はcp932。
''';p.write_text(s)
