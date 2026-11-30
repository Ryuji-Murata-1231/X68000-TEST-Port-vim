# Vim 上流テストスイート実行結果

確認日: 2026-11-30（日本時間）。上流テストは **全件成功ではありません**。失敗・異常終了・タイムアウトを対象外に読み替えていません。

## 対象と実行環境

- 上流 Vim 9.2.1428、コミット `afbacaf4176261df7fb95e46610b6b26d3429860`。取得済みの固定コミットを検証しました。
- 実行した vim.x の SHA256: `75f71265620c4f145634a92fd616c9fd10e2b5273fe19b84dd1ad71e93ae68a3`。製品バイナリは変更していません。
- 実際の X68000 用 MC68000/Newlib バイナリを、プロジェクト専用 run68x（メイン RAM 12 MB）で実行。Windows ホスト版 Vim で代用していません。
- スイートは -S runtest.vim を使う通常モードで起動。標準入力は無入力（EOF）、標準出力・エラーはログに保存します。実コンソールのキー入力や端末応答に依存する項目について、XM6／実機と同一条件ではありません。途中停止は未解決として記録しています。
- src/testdir/Make_all.mak の NEW_TESTS / TEST_VIM9 の個別テストと SCRIPTS_TINY、計 323 ファイルを対象にしました。test_alot / test_alot_latin / test_alot_utf8 は構成する個別ファイルを1回ずつ実行し、重複を避けました。
- 手動専用の test_largefile は下記の理由で実行対象外。ベンチマーク、codestyle、runtime の独立した syntax/indent テストは通常の src/testdir スイートとは別対象です。
- 上流の runtest.vim、各 Test_ 関数、assert、CheckFeature 等を利用。各テスト本体・期待値・上流スキップ条件は書き換えていません。原本 sources/vim は変更せず、短いパス projects/vim/t にコピーして実行しました。
- 実行時 runtime は上流コピーに、この移植で配布している軽量 filetype.vim を適用したものです。encoding は上流 runtest.vim が UTF-8 に変更します。これはコンソールでの UTF-8 日本語表示の保証ではありません。

## 集計

ファイル単位:

| 判定 | 数 |
|---|---:|
| PASS | 102 |
| FAIL | 161 |
| SKIP | 59 |
| INCOMPLETE | 1 |

関数単位（旧形式は1ファイルを1ケースとする。読み込み段階でスキップされたファイル内の関数数は加算しない）:

| 判定 | 数 |
|---|---:|
| PASS | 5217 |
| FAIL | 995 |
| SKIP | 1042 |
| ABORT | 12 |
| TIMEOUT | 55 |

- PASS: 上流 assert にエラーなし。SKIP: 上流のチェックが理由を付けて停止。FAIL: assert 不一致・例外。
- ABORT: 関数の完了記録がない（途中終了／中断）。TIMEOUT: ホストの無進捗監視で停止。NOT_RUN: 関数を発見したが到達できなかったもの。これらは未解決として扱います。
- ファイルの FAIL には関数の失敗のほか、スクリプト読み込み段階のエラーを含みます。関数が通っただけでファイル全体を成功にはしません。

- 上流起動器は失敗があっても qall! で終了するため、プロセスの終了コード0だけで成功にせず、各 assert とソース読み込み・完了記録から判定します。

- 初回の make test で Vim 自体の終了後に未到達の名前付き関数が残った4ファイルは、既に呼んだ関数を除外して4起動の追加実行を行いました。make-attempts.json が本実行、completion-attempts.json が追加分、attempts.json が統合集計の原本です。起動器も修正し、次回の make test ではこの続行を自動で行います。終了・停止した関数の失敗を成功に置き換える処理はありません。

## 実行できないものと理由

| 分類 | スキップ記録数（関数＋読み込み段階） |
|---|---:|
| PTY・非同期 job/channel 等（現行 Human68k/Newlib 構成に API なし） | 760 |
| ビルド機能が無効（OS 上永久に実装不可能という意味ではない） | 168 |
| GUI・OS クリップボード（要求範囲外／Human68k 標準 API なし） | 54 |
| 上流の個別条件（原文を参照） | 35 |
| 別 OS 固有のテスト（Human68k は Unix/Windows/macOS ではない） | 33 |
| タイマ・計時・プロファイル（現行移植で未実装／無効） | 26 |
| 外部プログラム要件（未導入／実行検出・シェル連携の制限） | 22 |

Human68k 標準環境に POSIX の fork/execve、PTY、非同期パイプ、Unix ジョブ制御、X11/Wayland はありません。この Newlib 構成では job/channel/:terminal/clientserver に依存するテストや、その仕組みを使う画面ダンプテストを実行できません。GUI は元の要求に従い含めていません。Unix/Windows 固有のテストは Human68k の仕様確認には使えません。

一方、timers/reltime、vartabs、組み込み Python/Ruby/Lua 等の無効機能や、外部ツールがないことは「X68000 では永久に実装不可能」という判断ではありません。現行ビルド／テスト環境の制限として分けています。外部ツールはホスト上に存在するだけでは、ゲストから利用できることにはなりません。

**機能判定の不整合も確認しました。** 共通コード用の UNIX マクロのため実測 has("unix")=1 となりますが、Human68k が POSIX OS になったわけではありません。また has("reltime")=0 でも exists("*reltimefloat")=1 です。このため上流の CheckUnix や CheckFunction だけでは止まらず、Unix 専用の入力・マウス・シグナル試験や正規表現の時間制限試験が実行される場合があります。これらの実測 FAIL / TIMEOUT も保持し、後から SKIP に書き換えていません。機能広告と実装の整合は別途修正が必要です。実測値は capabilities.json、機能一覧は version.txt に保存しました。

- test_largefile.vim / Test_largefile(): 4,000,000,000 バイトのファイルを作成します。現行 Newlib 構成の off_t は符号付き32 bitであり対象外です。上流の通常 make test からも除外され、手動実行専用です。
- タイムアウトや実行時クラッシュは、原因を確定していないため「OS の仕様上不可能」というスキップにしていません。12 MB のメモリ量、スタック、移植コード、run68x の DOS 実装等の切り分けが必要です。

全スキップの原文と対象ファイル・関数は [cases.csv](cases.csv) および [results.json](results.json) に保存しています。

test_expand_dllpath.vim は例外で、上流が SKIPPED を投げず、有効な *dll オプションがある場合だけ関数を動的に定義します。このビルドでは対象オプションがすべて無効で関数が生成されないことを上流ソースの s:generate_test_if_exists() と照合し、SOURCE CONDITION と明記して構成による SKIP に分類しました。

## テスト起動器と補助ツール

- opt_test.vim は上流 util/gen_opt_test.vim を X68000 用 Vim で実行して生成します。入力の optiondefs.h と options.txt をバッファに用意する起動スクリプトを使用。生成時の結果は manifest.json の option_generation と logs/option-generator.* に記録します。
- tests/upstream_tests.py が環境を作り、上流 runtest.vim を起動。runtest.patch は未実装 shellslash のオプション判定と、関数開始・終了・読み込みエラーの記録のみです。失敗を許可する TEST_MAY_FAIL は空、上流の flaky 再実行は無効にしました。
- 4 個の独立した作業ディレクトリを使用。各プロセスで 45 秒以上、関数開始／終了記録が進まなければ停止します。停止後は新しい Vim で、その関数と既に実行した関数を除いた残りを実行します。途中の失敗記録は保持し、成功へ置き換えません。
- 旧形式の .in テストは共通 setup.vim と UTF-8 の初期化後、公式 dotest.in を入力。比較時だけ CRLF を LF に正規化します。上流 Make_mvc.mak も出力を ff=unix に変換して .ok と比較します。変換前の実測出力とハッシュも保存しています。
- 既存の Human68k COMMAND.X をゲスト側のシェルとして配置し、shelltemp を指定。Unix sh の構文・プロセス機構までエミュレートするものではありません。子 Vim が起動できず出力ファイルがないケースは FAIL のまま記録しています。
- 上流 xxd.c も MC68000/Newlib 用 xxd.x にビルドし、テスト領域に配置しました。Newlib のテキスト変換を避けるバイナリ入出力の差分は xxd-x68k.patch に保存しています。上流の executable() 判定で利用不可となる場合は、そのスキップを保持します。配置しただけではテスト成功と判定しません。

xxd.x 自体は起動でき、NUL・CRLF・Ctrl-Z・0x80・0xFF を含むバイナリの往復変換にも成功しました（toolcheck/results.json）。一方、run68x で DOS_FILES の拡張子欄を測定すると 00,00,00、Newlib stat の実行権限ビットは0でした（stat-probe.txt、診断ソース ../upstream_stat_probe.c）。Newlib stat.c はこの拡張子欄で .x/.z の実行権限を判断しますが、run68x の Files() は packed name を埋める一方、この予約領域の拡張子欄を埋めていません。この組合せが executable()=0 と上流 xxd テストのスキップにつながっています。X68000 で xxd が実行不可能という意味ではなく、テスト用エミュレータと libc の互換性に未解決点があります。

## ファイル別の結果

| ファイル | 判定 | 関数内訳・理由 |
|---|---|---|
| [test10.in](logs/test10.console) | PASS |  |
| [test20.in](logs/test20.console) | PASS |  |
| [test21.in](logs/test21.console) | FAIL | ; Actual output differs or is missing; raw output preserved |
| [test22.in](logs/test22.console) | FAIL | ; Actual output differs or is missing; raw output preserved |
| [test23.in](logs/test23.console) | PASS |  |
| [test24.in](logs/test24.console) | PASS |  |
| [test25.in](logs/test25.console) | PASS |  |
| [test26.in](logs/test26.console) | PASS |  |
| [test27.in](logs/test27.console) | FAIL | ; Actual output differs or is missing; raw output preserved |
| [test28.in](logs/test28.console) | PASS |  |
| [test29.in](logs/test29.console) | PASS |  |
| [test_arabic.vim](logs/test_arabic.console) | SKIP | ; SKIPPED test_arabic.vim: arabic feature missing |
| [test_arglist.vim](logs/test_arglist.console) | FAIL | PASS=22, FAIL=3, SKIP=1 |
| [test_assert.vim](logs/test_assert.console) | FAIL | PASS=25, FAIL=1, SKIP=1 |
| [test_autochdir.vim](logs/test_autochdir.console) | FAIL | FAIL=2, PASS=3 |
| [test_autocmd.vim](logs/test_autocmd.console) | FAIL | PASS=120, FAIL=17, SKIP=33, ABORT=2; PROCESS_ABORT=2 |
| [test_autoload.vim](logs/test_autoload.console) | PASS | PASS=3 |
| [test_backspace_opt.vim](logs/test_backspace_opt.console) | PASS | PASS=3 |
| [test_backup.vim](logs/test_backup.console) | FAIL | PASS=3, FAIL=2 |
| [test_balloon.vim](logs/test_balloon.console) | SKIP | ; SKIPPED test_balloon.vim: balloon_eval_term feature missing |
| [test_balloon_gui.vim](logs/test_balloon_gui.console) | SKIP | ; SKIPPED test_balloon_gui.vim: only works in the GUI |
| [test_behave.vim](logs/test_behave.console) | PASS | PASS=3 |
| [test_blob.vim](logs/test_blob.console) | FAIL | PASS=32, FAIL=1, SKIP=1 |
| [test_blockedit.vim](logs/test_blockedit.console) | FAIL | PASS=3, TIMEOUT=2; PROCESS_ABORT=2 |
| [test_breakindent.vim](logs/test_breakindent.console) | PASS | PASS=31, SKIP=22 |
| [test_buffer.vim](logs/test_buffer.console) | FAIL | PASS=23, FAIL=4, SKIP=2 |
| [test_bufline.vim](logs/test_bufline.console) | FAIL | PASS=9, FAIL=3, SKIP=1 |
| [test_bufwintabinfo.vim](logs/test_bufwintabinfo.console) | FAIL | PASS=7, FAIL=1 |
| [test_cd.vim](logs/test_cd.console) | FAIL | PASS=5, FAIL=10, SKIP=2 |
| [test_cdo.vim](logs/test_cdo.console) | PASS | PASS=3 |
| [test_changedtick.vim](logs/test_changedtick.console) | PASS | PASS=6 |
| [test_changelist.vim](logs/test_changelist.console) | PASS | PASS=4 |
| [test_channel.vim](logs/test_channel.console) | SKIP | ; SKIPPED test_channel.vim: channel feature missing |
| [test_charsearch.vim](logs/test_charsearch.console) | PASS | PASS=5 |
| [test_charsearch_utf8.vim](logs/test_charsearch_utf8.console) | PASS | PASS=1 |
| [test_checkpath.vim](logs/test_checkpath.console) | FAIL | FAIL=3, PASS=1 |
| [test_cindent.vim](logs/test_cindent.console) | PASS | PASS=69 |
| [test_cjk_linebreak.vim](logs/test_cjk_linebreak.console) | PASS | PASS=7 |
| [test_clientserver.vim](logs/test_clientserver.console) | SKIP | ; SKIPPED test_clientserver.vim: job feature missing |
| [test_clipmethod.vim](logs/test_clipmethod.console) | SKIP | ; SKIPPED test_clipmethod.vim: job feature missing |
| [test_close_count.vim](logs/test_close_count.console) | PASS | PASS=4 |
| [test_cmd_lists.vim](logs/test_cmd_lists.console) | FAIL | FAIL=1 |
| [test_cmdline.vim](logs/test_cmdline.console) | FAIL | PASS=114, SKIP=45, FAIL=22 |
| [test_cmdmods.vim](logs/test_cmdmods.console) | FAIL | PASS=2, FAIL=1 |
| [test_cmdwin.vim](logs/test_cmdwin.console) | FAIL | PASS=24, FAIL=1, SKIP=6 |
| [test_command_count.vim](logs/test_command_count.console) | PASS | PASS=5 |
| [test_comments.vim](logs/test_comments.console) | PASS | PASS=12 |
| [test_comparators.vim](logs/test_comparators.console) | PASS | PASS=1 |
| [test_compiler.vim](logs/test_compiler.console) | FAIL | SKIP=1, FAIL=4, PASS=4 |
| [test_conceal.vim](logs/test_conceal.console) | FAIL | FAIL=2, SKIP=11, PASS=1 |
| [test_const.vim](logs/test_const.console) | PASS | PASS=12 |
| [test_cpoptions.vim](logs/test_cpoptions.console) | FAIL | PASS=43, FAIL=3 |
| [test_crash.vim](logs/test_crash.console) | SKIP | ; SKIPPED test_crash.vim: cannot make screendumps |
| [test_crypt.vim](logs/test_crypt.console) | FAIL | FAIL=10, SKIP=15, PASS=4 |
| [test_cscope.vim](logs/test_cscope.console) | SKIP | ; SKIPPED test_cscope.vim: cscope feature missing |
| [test_cursor_func.vim](logs/test_cursor_func.console) | PASS | PASS=17, SKIP=1 |
| [test_cursorline.vim](logs/test_cursorline.console) | FAIL | SKIP=6, FAIL=3, PASS=1 |
| [test_curswant.vim](logs/test_curswant.console) | PASS | PASS=1, SKIP=1 |
| [test_debugger.vim](logs/test_debugger.console) | SKIP | ; SKIPPED test_debugger.vim: cannot run Vim in a terminal window |
| [test_delete.vim](logs/test_delete.console) | FAIL | PASS=4, SKIP=1, FAIL=3 |
| [test_diffmode.vim](logs/test_diffmode.console) | FAIL | SKIP=34, PASS=49, FAIL=7 |
| [test_digraph.vim](logs/test_digraph.console) | FAIL | PASS=10, SKIP=5, FAIL=1 |
| [test_display.vim](logs/test_display.console) | PASS | SKIP=15, PASS=7 |
| [test_edit.vim](logs/test_edit.console) | FAIL | PASS=68, SKIP=17, FAIL=5 |
| [test_environ.vim](logs/test_environ.console) | FAIL | FAIL=2, PASS=3, SKIP=1 |
| [test_erasebackword.vim](logs/test_erasebackword.console) | PASS | PASS=1 |
| [test_escaped_glob.vim](logs/test_escaped_glob.console) | FAIL | FAIL=1, PASS=1 |
| [test_eval_stuff.vim](logs/test_eval_stuff.console) | FAIL | PASS=42, SKIP=2, ABORT=1; PROCESS_ABORT=1 |
| [test_ex_delete.vim](logs/test_ex_delete.console) | PASS | PASS=5 |
| [test_ex_equal.vim](logs/test_ex_equal.console) | PASS | PASS=1 |
| [test_ex_mode.vim](logs/test_ex_mode.console) | FAIL | PASS=16, SKIP=3, FAIL=2 |
| [test_ex_undo.vim](logs/test_ex_undo.console) | PASS | PASS=1 |
| [test_ex_z.vim](logs/test_ex_z.console) | PASS | PASS=4 |
| [test_excmd.vim](logs/test_excmd.console) | FAIL | SKIP=9, PASS=23, FAIL=3 |
| [test_exec_while_if.vim](logs/test_exec_while_if.console) | PASS | PASS=1 |
| [test_execute_func.vim](logs/test_execute_func.console) | FAIL | PASS=9, FAIL=1, SKIP=1 |
| [test_exists.vim](logs/test_exists.console) | PASS | PASS=3 |
| [test_exists_autocmd.vim](logs/test_exists_autocmd.console) | PASS | PASS=1 |
| [test_exit.vim](logs/test_exit.console) | FAIL | FAIL=3 |
| [test_expand.vim](logs/test_expand.console) | FAIL | PASS=5, FAIL=4 |
| [test_expand_dllpath.vim](logs/test_expand_dllpath.console) | SKIP | ; SOURCE CONDITION: luadll/perldll/pythondll/pythonthreedll/rubydll/tcldll option not supported; upstream s:generate_test_if_exists() generated no Test_ functions |
| [test_expand_func.vim](logs/test_expand_func.console) | FAIL | PASS=5, FAIL=2 |
| [test_expr.vim](logs/test_expr.console) | FAIL | ABORT=1, PASS=34, TIMEOUT=1, FAIL=2; PROCESS_ABORT=2 |
| [test_expr_utf8.vim](logs/test_expr_utf8.console) | PASS | PASS=2 |
| [test_file_perm.vim](logs/test_file_perm.console) | FAIL | FAIL=1 |
| [test_file_size.vim](logs/test_file_size.console) | FAIL | FAIL=1, SKIP=1 |
| [test_filechanged.vim](logs/test_filechanged.console) | FAIL | PASS=5, FAIL=2 |
| [test_filecopy.vim](logs/test_filecopy.console) | FAIL | PASS=3, FAIL=1 |
| [test_fileformat.vim](logs/test_fileformat.console) | FAIL | PASS=5, FAIL=1 |
| [test_filetype.vim](logs/test_filetype.console) | FAIL | FAIL=72, SKIP=1, PASS=6, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_filter_cmd.vim](logs/test_filter_cmd.console) | FAIL | PASS=4, FAIL=3 |
| [test_filter_map.vim](logs/test_filter_map.console) | FAIL | PASS=17, ABORT=1; PROCESS_ABORT=1 |
| [test_find_complete.vim](logs/test_find_complete.console) | FAIL | FAIL=1, SKIP=1 |
| [test_findfile.vim](logs/test_findfile.console) | FAIL | FAIL=7, PASS=5, SKIP=1 |
| [test_fixeol.vim](logs/test_fixeol.console) | PASS | PASS=2 |
| [test_flatten.vim](logs/test_flatten.console) | PASS | PASS=4 |
| [test_float_func.vim](logs/test_float_func.console) | FAIL | PASS=24, FAIL=4 |
| [test_fnameescape.vim](logs/test_fnameescape.console) | PASS | PASS=1 |
| [test_fnamemodify.vim](logs/test_fnamemodify.console) | FAIL | FAIL=1, PASS=2 |
| [test_fold.vim](logs/test_fold.console) | FAIL | PASS=62, SKIP=6, FAIL=2 |
| [test_format.vim](logs/test_format.console) | FAIL | PASS=4, FAIL=2 |
| [test_function_lists.vim](logs/test_function_lists.console) | FAIL | FAIL=2 |
| [test_functions.vim](logs/test_functions.console) | FAIL | PASS=105, FAIL=16, SKIP=27 |
| [test_ga.vim](logs/test_ga.console) | PASS | PASS=1 |
| [test_getcwd.vim](logs/test_getcwd.console) | FAIL | FAIL=3 |
| [test_gettext.vim](logs/test_gettext.console) | SKIP | ; SKIPPED test_gettext.vim: gettext feature missing |
| [test_gettext_cp1251.vim](logs/test_gettext_cp1251.console) | SKIP | ; SKIPPED test_gettext_cp1251.vim: gettext feature missing |
| [test_gettext_make.vim](logs/test_gettext_make.console) | SKIP | ; SKIPPED test_gettext_make.vim: gettext feature missing |
| [test_gettext_utf8.vim](logs/test_gettext_utf8.console) | SKIP | ; SKIPPED test_gettext_utf8.vim: gettext feature missing |
| [test_getvar.vim](logs/test_getvar.console) | PASS | PASS=6 |
| [test_gf.vim](logs/test_gf.console) | FAIL | FAIL=6, PASS=4 |
| [test_glob2regpat.vim](logs/test_glob2regpat.console) | PASS | PASS=2 |
| [test_global.vim](logs/test_global.console) | PASS | PASS=8, SKIP=2 |
| [test_gn.vim](logs/test_gn.console) | PASS | PASS=4 |
| [test_goto.vim](logs/test_goto.console) | FAIL | PASS=25, FAIL=1 |
| [test_gui.vim](logs/test_gui.console) | SKIP | ; SKIPPED test_gui.vim: cannot start the GUI |
| [test_gui_init.vim](logs/test_gui_init.console) | SKIP | ; SKIPPED test_gui_init.vim: cannot start the GUI |
| [test_hardcopy.vim](logs/test_hardcopy.console) | FAIL | PASS=3, SKIP=7, FAIL=1 |
| [test_help.vim](logs/test_help.console) | FAIL | FAIL=7, PASS=9 |
| [test_help_tagjump.vim](logs/test_help_tagjump.console) | FAIL | PASS=2, FAIL=1 |
| [test_hide.vim](logs/test_hide.console) | PASS | PASS=1 |
| [test_highlight.vim](logs/test_highlight.console) | FAIL | PASS=19, SKIP=28, FAIL=6 |
| [test_history.vim](logs/test_history.console) | PASS | PASS=8 |
| [test_hlsearch.vim](logs/test_hlsearch.console) | FAIL | PASS=2, SKIP=2, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_image.vim](logs/test_image.console) | SKIP | ; SKIPPED test_image.vim: image feature missing |
| [test_iminsert.vim](logs/test_iminsert.console) | PASS | SKIP=3, PASS=3 |
| [test_increment.vim](logs/test_increment.console) | PASS | PASS=48 |
| [test_increment_dbcs.vim](logs/test_increment_dbcs.console) | PASS | PASS=1 |
| [test_indent.vim](logs/test_indent.console) | FAIL | PASS=14, TIMEOUT=1, SKIP=2; PROCESS_ABORT=1 |
| [test_input.vim](logs/test_input.console) | PASS | PASS=7 |
| [test_ins_complete.vim](logs/test_ins_complete.console) | FAIL | PASS=86, FAIL=36, SKIP=20 |
| [test_ins_complete_no_halt.vim](logs/test_ins_complete_no_halt.console) | FAIL | FAIL=1, PASS=1 |
| [test_interrupt.vim](logs/test_interrupt.console) | PASS | PASS=1 |
| [test_job_fails.vim](logs/test_job_fails.console) | SKIP | SKIP=1 |
| [test_join.vim](logs/test_join.console) | PASS | PASS=6 |
| [test_json.vim](logs/test_json.console) | FAIL | PASS=6, FAIL=2 |
| [test_jumplist.vim](logs/test_jumplist.console) | PASS | PASS=4 |
| [test_lambda.vim](logs/test_lambda.console) | FAIL | PASS=26, TIMEOUT=1, SKIP=2; PROCESS_ABORT=1 |
| [test_langmap.vim](logs/test_langmap.console) | SKIP | ; SKIPPED test_langmap.vim: langmap feature missing |
| [test_let.vim](logs/test_let.console) | FAIL | PASS=12, FAIL=1 |
| [test_lineending.vim](logs/test_lineending.console) | PASS | PASS=1 |
| [test_lispindent.vim](logs/test_lispindent.console) | PASS | PASS=5 |
| [test_listchars.vim](logs/test_listchars.console) | PASS | PASS=7, SKIP=1 |
| [test_listdict.vim](logs/test_listdict.console) | FAIL | PASS=78, FAIL=4 |
| [test_listener.vim](logs/test_listener.console) | FAIL | PASS=28, FAIL=2, SKIP=3 |
| [test_listlbr.vim](logs/test_listlbr.console) | FAIL | PASS=17, SKIP=1, FAIL=1 |
| [test_listlbr_utf8.vim](logs/test_listlbr_utf8.console) | PASS | PASS=15, SKIP=2 |
| [test_lua.vim](logs/test_lua.console) | PASS | PASS=1; SKIPPED test_lua.vim: lua feature missing |
| [test_makeencoding.vim](logs/test_makeencoding.console) | SKIP | ; SKIPPED test_makeencoding.vim: python program missing |
| [test_map_functions.vim](logs/test_map_functions.console) | FAIL | PASS=11, FAIL=1 |
| [test_mapping.vim](logs/test_mapping.console) | PASS | PASS=53, SKIP=12 |
| [test_marks.vim](logs/test_marks.console) | FAIL | PASS=13, FAIL=1 |
| [test_match.vim](logs/test_match.console) | FAIL | PASS=10, SKIP=7, FAIL=2 |
| [test_matchadd_conceal.vim](logs/test_matchadd_conceal.console) | FAIL | FAIL=7, SKIP=2, PASS=3 |
| [test_matchadd_conceal_utf8.vim](logs/test_matchadd_conceal_utf8.console) | FAIL | FAIL=1 |
| [test_matchfuzzy.vim](logs/test_matchfuzzy.console) | FAIL | PASS=8, SKIP=1, FAIL=1 |
| [test_memory_usage.vim](logs/test_memory_usage.console) | SKIP | ; SKIPPED test_memory_usage.vim: terminal feature missing |
| [test_menu.vim](logs/test_menu.console) | FAIL | PASS=14, TIMEOUT=2, SKIP=3; PROCESS_ABORT=2 |
| [test_messages.vim](logs/test_messages.console) | PASS | SKIP=24, PASS=11 |
| [test_method.vim](logs/test_method.console) | PASS | PASS=10 |
| [test_mksession.vim](logs/test_mksession.console) | FAIL | FAIL=40, PASS=14, SKIP=12 |
| [test_mksession_utf8.vim](logs/test_mksession_utf8.console) | PASS | PASS=2 |
| [test_modeless.vim](logs/test_modeless.console) | SKIP | SKIP=4 |
| [test_modeline.vim](logs/test_modeline.console) | FAIL | PASS=10, FAIL=12, SKIP=1 |
| [test_move.vim](logs/test_move.console) | PASS | PASS=1, SKIP=1 |
| [test_mswin_event.vim](logs/test_mswin_event.console) | SKIP | ; SKIPPED test_mswin_event.vim: only works on MS-Windows |
| [test_mzscheme.vim](logs/test_mzscheme.console) | SKIP | ; SKIPPED test_mzscheme.vim: mzscheme feature missing |
| [test_nested_function.vim](logs/test_nested_function.console) | FAIL | ABORT=1, PASS=2; PROCESS_ABORT=1 |
| [test_netbeans.vim](logs/test_netbeans.console) | SKIP | ; SKIPPED test_netbeans.vim: netbeans_intg feature missing |
| [test_normal.vim](logs/test_normal.console) | FAIL | PASS=101, FAIL=11, SKIP=10 |
| [test_number.vim](logs/test_number.console) | PASS | PASS=12, SKIP=5 |
| [test_options.vim](logs/test_options.console) | FAIL | PASS=66, FAIL=20, SKIP=9 |
| [test_options_all.vim](logs/test_options_all.console) | INCOMPLETE | SKIP=1; Upstream option-test generator failed: {'exit_code': 0, 'generated': False, 'errors': '\nError: Vim:E492: Not an editor command: \t  endif in command line..script E:\\X68_DEV\\projects\\vim\\t\\src\\testdir\\portgen.vim[4]..E:\\X68_DEV\\projects\\vim\\t\\src\\testdir\\util\\gen_opt_test.vim, line 507\n'} |
| [test_packadd.vim](logs/test_packadd.console) | FAIL | FAIL=12, PASS=1 |
| [test_partial.vim](logs/test_partial.console) | PASS | PASS=18, SKIP=3 |
| [test_paste.vim](logs/test_paste.console) | PASS | SKIP=5, PASS=8 |
| [test_perl.vim](logs/test_perl.console) | SKIP | ; SKIPPED test_perl.vim: perl feature missing |
| [test_plugin_ccomplete.vim](logs/test_plugin_ccomplete.console) | FAIL | FAIL=1, TIMEOUT=3; PROCESS_ABORT=3 |
| [test_plugin_comment.vim](logs/test_plugin_comment.console) | FAIL | PASS=16, TIMEOUT=9, FAIL=4; PROCESS_ABORT=9 |
| [test_plugin_csscomplete.vim](logs/test_plugin_csscomplete.console) | PASS | PASS=2 |
| [test_plugin_glvs.vim](logs/test_plugin_glvs.console) | FAIL | SKIP=11, FAIL=1 |
| [test_plugin_gnat.vim](logs/test_plugin_gnat.console) | FAIL | FAIL=1 |
| [test_plugin_helpcurwin.vim](logs/test_plugin_helpcurwin.console) | FAIL | FAIL=1 |
| [test_plugin_helptoc.vim](logs/test_plugin_helptoc.console) | PASS | PASS=1, SKIP=1 |
| [test_plugin_man.vim](logs/test_plugin_man.console) | FAIL | FAIL=6 |
| [test_plugin_matchit.vim](logs/test_plugin_matchit.console) | FAIL | FAIL=1, PASS=4 |
| [test_plugin_matchparen.vim](logs/test_plugin_matchparen.console) | SKIP | SKIP=7 |
| [test_plugin_netrw.vim](logs/test_plugin_netrw.console) | FAIL | FAIL=42 |
| [test_plugin_osc52.vim](logs/test_plugin_osc52.console) | SKIP | ; SKIPPED test_plugin_osc52.vim: cannot run Vim in a terminal window |
| [test_plugin_phpcomplete.vim](logs/test_plugin_phpcomplete.console) | PASS | PASS=2 |
| [test_plugin_python3complete.vim](logs/test_plugin_python3complete.console) | SKIP | ; SKIPPED test_plugin_python3complete.vim: python3 feature missing |
| [test_plugin_rubycomplete.vim](logs/test_plugin_rubycomplete.console) | SKIP | ; SKIPPED test_plugin_rubycomplete.vim: ruby feature missing |
| [test_plugin_tar.vim](logs/test_plugin_tar.console) | SKIP | ; SKIPPED test_plugin_tar.vim: tar program not executable |
| [test_plugin_termdebug.vim](logs/test_plugin_termdebug.console) | SKIP | ; SKIPPED test_plugin_termdebug.vim: terminal feature missing |
| [test_plugin_tohtml.vim](logs/test_plugin_tohtml.console) | FAIL | FAIL=2 |
| [test_plugin_tutor.vim](logs/test_plugin_tutor.console) | FAIL | FAIL=1, SKIP=1, PASS=1 |
| [test_plugin_vimball.vim](logs/test_plugin_vimball.console) | PASS | PASS=5 |
| [test_plugin_zip.vim](logs/test_plugin_zip.console) | SKIP | ; SKIPPED test_plugin_zip.vim: unzip program not executable |
| [test_plus_arg_edit.vim](logs/test_plus_arg_edit.console) | PASS | PASS=3 |
| [test_popup.vim](logs/test_popup.console) | FAIL | PASS=35, SKIP=37, FAIL=1 |
| [test_popupwin.vim](logs/test_popupwin.console) | PASS | PASS=63, SKIP=113 |
| [test_popupwin_textprop.vim](logs/test_popupwin_textprop.console) | PASS | SKIP=3, PASS=1 |
| [test_preview.vim](logs/test_preview.console) | FAIL | FAIL=2, PASS=3, SKIP=1 |
| [test_profile.vim](logs/test_profile.console) | SKIP | ; SKIPPED test_profile.vim: profile feature missing |
| [test_prompt_buffer.vim](logs/test_prompt_buffer.console) | SKIP | ; SKIPPED test_prompt_buffer.vim: channel feature missing |
| [test_put.vim](logs/test_put.console) | FAIL | PASS=32, SKIP=2, FAIL=1 |
| [test_python2.vim](logs/test_python2.console) | SKIP | ; SKIPPED test_python2.vim: python feature missing |
| [test_python3.vim](logs/test_python3.console) | SKIP | ; SKIPPED test_python3.vim: python3 feature missing |
| [test_pyx2.vim](logs/test_pyx2.console) | SKIP | ; SKIPPED test_pyx2.vim: python feature missing |
| [test_pyx3.vim](logs/test_pyx3.console) | SKIP | ; SKIPPED test_pyx3.vim: python3 feature missing |
| [test_quickfix.vim](logs/test_quickfix.console) | FAIL | PASS=142, FAIL=28, SKIP=4, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_quotestar.vim](logs/test_quotestar.console) | SKIP | ; SKIPPED test_quotestar.vim: clipboard_working feature missing |
| [test_random.vim](logs/test_random.console) | FAIL | FAIL=2, PASS=1 |
| [test_recover.vim](logs/test_recover.console) | FAIL | SKIP=2, PASS=5, FAIL=5, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_regex_char_classes.vim](logs/test_regex_char_classes.console) | PASS | PASS=3 |
| [test_regexp_latin.vim](logs/test_regexp_latin.console) | FAIL | PASS=30, ABORT=1, FAIL=4, TIMEOUT=1; PROCESS_ABORT=2 |
| [test_regexp_utf8.vim](logs/test_regexp_utf8.console) | FAIL | PASS=25, FAIL=3, TIMEOUT=2; PROCESS_ABORT=2 |
| [test_registers.vim](logs/test_registers.console) | FAIL | PASS=35, SKIP=10, FAIL=1 |
| [test_reltime.vim](logs/test_reltime.console) | SKIP | ; SKIPPED test_reltime.vim: reltime feature missing |
| [test_remote.vim](logs/test_remote.console) | SKIP | ; SKIPPED test_remote.vim: clientserver feature missing |
| [test_rename.vim](logs/test_rename.console) | FAIL | FAIL=3, PASS=4 |
| [test_restricted.vim](logs/test_restricted.console) | FAIL | SKIP=2, FAIL=4 |
| [test_retab.vim](logs/test_retab.console) | FAIL | FAIL=1, PASS=3 |
| [test_ruby.vim](logs/test_ruby.console) | SKIP | ; SKIPPED test_ruby.vim: ruby feature missing |
| [test_scriptnames.vim](logs/test_scriptnames.console) | FAIL | FAIL=1, PASS=2 |
| [test_scroll_opt.vim](logs/test_scroll_opt.console) | FAIL | PASS=36, SKIP=33, FAIL=1, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_scrollbind.vim](logs/test_scrollbind.console) | PASS | PASS=2 |
| [test_search.vim](logs/test_search.console) | FAIL | SKIP=20, PASS=56, FAIL=9, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_search_stat.vim](logs/test_search_stat.console) | FAIL | TIMEOUT=1, SKIP=7, FAIL=2, PASS=2; PROCESS_ABORT=1 |
| [test_searchpos.vim](logs/test_searchpos.console) | PASS | PASS=1 |
| [test_selectmode.vim](logs/test_selectmode.console) | FAIL | PASS=9, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_set.vim](logs/test_set.console) | PASS | PASS=4 |
| [test_sha256.vim](logs/test_sha256.console) | PASS | PASS=1 |
| [test_shell.vim](logs/test_shell.console) | FAIL | FAIL=6, PASS=3, ABORT=1, SKIP=1; PROCESS_ABORT=1 |
| [test_shift.vim](logs/test_shift.console) | PASS | PASS=11, SKIP=9 |
| [test_shortpathname.vim](logs/test_shortpathname.console) | SKIP | ; SKIPPED test_shortpathname.vim: only works on MS-Windows |
| [test_signals.vim](logs/test_signals.console) | FAIL | FAIL=3, SKIP=3 |
| [test_signs.vim](logs/test_signs.console) | PASS | PASS=20, SKIP=2 |
| [test_sleep.vim](logs/test_sleep.console) | FAIL | FAIL=1 |
| [test_smartindent.vim](logs/test_smartindent.console) | PASS | PASS=11 |
| [test_sort.vim](logs/test_sort.console) | FAIL | PASS=18, FAIL=1 |
| [test_sound.vim](logs/test_sound.console) | SKIP | ; SKIPPED test_sound.vim: sound feature missing |
| [test_source.vim](logs/test_source.console) | FAIL | PASS=14, SKIP=1, FAIL=1 |
| [test_source_utf8.vim](logs/test_source_utf8.console) | PASS | PASS=3 |
| [test_spell.vim](logs/test_spell.console) | FAIL | FAIL=31, PASS=14, SKIP=3 |
| [test_spell_utf8.vim](logs/test_spell_utf8.console) | FAIL | FAIL=9, PASS=6 |
| [test_spellfile.vim](logs/test_spellfile.console) | FAIL | FAIL=13, PASS=16 |
| [test_spellrare.vim](logs/test_spellrare.console) | FAIL | FAIL=1 |
| [test_stacktrace.vim](logs/test_stacktrace.console) | PASS | PASS=4, SKIP=1 |
| [test_startup.vim](logs/test_startup.console) | FAIL | PASS=2, SKIP=23, FAIL=44 |
| [test_startup_utf8.vim](logs/test_startup_utf8.console) | FAIL | SKIP=3, FAIL=1 |
| [test_stat.vim](logs/test_stat.console) | FAIL | SKIP=5, FAIL=2, PASS=4 |
| [test_statusline.vim](logs/test_statusline.console) | FAIL | PASS=22, FAIL=2, SKIP=8 |
| [test_statuslineopt.vim](logs/test_statuslineopt.console) | PASS | SKIP=9, PASS=8 |
| [test_substitute.vim](logs/test_substitute.console) | FAIL | PASS=59, SKIP=1, FAIL=2 |
| [test_suspend.vim](logs/test_suspend.console) | SKIP | SKIP=2 |
| [test_swap.vim](logs/test_swap.console) | FAIL | PASS=6, FAIL=9, SKIP=1 |
| [test_syn_attr.vim](logs/test_syn_attr.console) | PASS | PASS=2 |
| [test_syntax.vim](logs/test_syntax.console) | FAIL | PASS=28, FAIL=1, SKIP=3, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_system.vim](logs/test_system.console) | FAIL | FAIL=3, PASS=1, SKIP=4 |
| [test_tab.vim](logs/test_tab.console) | PASS | PASS=2 |
| [test_tabline.vim](logs/test_tabline.console) | PASS | PASS=10, SKIP=3 |
| [test_tabpage.vim](logs/test_tabpage.console) | FAIL | PASS=24, SKIP=2, FAIL=1 |
| [test_tabpanel.vim](logs/test_tabpanel.console) | SKIP | ; SKIPPED test_tabpanel.vim: tabpanel feature missing |
| [test_tagcase.vim](logs/test_tagcase.console) | FAIL | PASS=1, FAIL=1 |
| [test_tagfunc.vim](logs/test_tagfunc.console) | PASS | PASS=11 |
| [test_tagjump.vim](logs/test_tagjump.console) | FAIL | FAIL=34, PASS=6, SKIP=3 |
| [test_taglist.vim](logs/test_taglist.console) | FAIL | FAIL=11, SKIP=4, PASS=1 |
| [test_tcl.vim](logs/test_tcl.console) | SKIP | ; SKIPPED test_tcl.vim: tcl feature missing |
| [test_termcodes.vim](logs/test_termcodes.console) | FAIL | TIMEOUT=10, PASS=35, FAIL=27, SKIP=11; PROCESS_ABORT=10 |
| [test_termencoding.vim](logs/test_termencoding.console) | SKIP | ; SKIPPED test_termencoding.vim: iconv feature missing |
| [test_terminal.vim](logs/test_terminal.console) | SKIP | ; SKIPPED test_terminal.vim: terminal feature missing |
| [test_terminal2.vim](logs/test_terminal2.console) | SKIP | ; SKIPPED test_terminal2.vim: terminal feature missing |
| [test_terminal3.vim](logs/test_terminal3.console) | SKIP | ; SKIPPED test_terminal3.vim: terminal feature missing |
| [test_terminal_fail.vim](logs/test_terminal_fail.console) | SKIP | ; SKIPPED test_terminal_fail.vim: terminal feature missing |
| [test_textformat.vim](logs/test_textformat.console) | PASS | PASS=31 |
| [test_textobjects.vim](logs/test_textobjects.console) | PASS | PASS=22 |
| [test_textprop.vim](logs/test_textprop.console) | FAIL | PASS=78, SKIP=81, TIMEOUT=1, FAIL=9; PROCESS_ABORT=1 |
| [test_textprop2.vim](logs/test_textprop2.console) | FAIL | PASS=13, FAIL=2 |
| [test_timers.vim](logs/test_timers.console) | SKIP | ; SKIPPED test_timers.vim: timers feature missing |
| [test_true_false.vim](logs/test_true_false.console) | FAIL | PASS=2, FAIL=1 |
| [test_trycatch.vim](logs/test_trycatch.console) | FAIL | PASS=31, FAIL=1 |
| [test_tuple.vim](logs/test_tuple.console) | FAIL | PASS=108, FAIL=10, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_undo.vim](logs/test_undo.console) | FAIL | PASS=36, SKIP=1, FAIL=7 |
| [test_uniq.vim](logs/test_uniq.console) | PASS | PASS=5 |
| [test_unlet.vim](logs/test_unlet.console) | FAIL | PASS=6, FAIL=1 |
| [test_user_func.vim](logs/test_user_func.console) | FAIL | PASS=30, FAIL=6 |
| [test_usercommands.vim](logs/test_usercommands.console) | PASS | PASS=30, SKIP=1 |
| [test_utf8.vim](logs/test_utf8.console) | PASS | PASS=13, SKIP=3 |
| [test_utf8_comparisons.vim](logs/test_utf8_comparisons.console) | FAIL | FAIL=1, PASS=2 |
| [test_vartabs.vim](logs/test_vartabs.console) | SKIP | ; SKIPPED test_vartabs.vim: vartabs feature missing |
| [test_version.vim](logs/test_version.console) | FAIL | FAIL=1, PASS=1, SKIP=1 |
| [test_vim9_assign.vim](logs/test_vim9_assign.console) | FAIL | PASS=91, FAIL=1, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_vim9_builtin.vim](logs/test_vim9_builtin.console) | FAIL | PASS=393, SKIP=83, FAIL=13, TIMEOUT=2, ABORT=1; PROCESS_ABORT=4 |
| [test_vim9_class.vim](logs/test_vim9_class.console) | FAIL | TIMEOUT=1, PASS=143, FAIL=6; PROCESS_ABORT=1 |
| [test_vim9_cmd.vim](logs/test_vim9_cmd.console) | FAIL | PASS=71, FAIL=2, SKIP=2 |
| [test_vim9_disassemble.vim](logs/test_vim9_disassemble.console) | FAIL | PASS=139, SKIP=2, FAIL=6 |
| [test_vim9_enum.vim](logs/test_vim9_enum.console) | FAIL | PASS=65, FAIL=2 |
| [test_vim9_expr.vim](logs/test_vim9_expr.console) | FAIL | PASS=85, SKIP=2, FAIL=2, TIMEOUT=1, ABORT=1; PROCESS_ABORT=2 |
| [test_vim9_fails.vim](logs/test_vim9_fails.console) | PASS | SKIP=2, PASS=1 |
| [test_vim9_func.vim](logs/test_vim9_func.console) | FAIL | PASS=172, FAIL=8, SKIP=7 |
| [test_vim9_generics.vim](logs/test_vim9_generics.console) | PASS | PASS=66 |
| [test_vim9_import.vim](logs/test_vim9_import.console) | FAIL | PASS=76, FAIL=13, SKIP=3 |
| [test_vim9_interface.vim](logs/test_vim9_interface.console) | FAIL | PASS=21, FAIL=1 |
| [test_vim9_python3.vim](logs/test_vim9_python3.console) | SKIP | ; SKIPPED test_vim9_python3.vim: python3 feature missing |
| [test_vim9_script.vim](logs/test_vim9_script.console) | FAIL | PASS=150, FAIL=6, SKIP=12, TIMEOUT=5; PROCESS_ABORT=5 |
| [test_vim9_typealias.vim](logs/test_vim9_typealias.console) | PASS | PASS=45, SKIP=1 |
| [test_viminfo.vim](logs/test_viminfo.console) | FAIL | FAIL=34, PASS=7, SKIP=1 |
| [test_vimscript.vim](logs/test_vimscript.console) | FAIL | PASS=76, FAIL=59, SKIP=3 |
| [test_virtualedit.vim](logs/test_virtualedit.console) | PASS | PASS=30 |
| [test_visual.vim](logs/test_visual.console) | FAIL | PASS=73, FAIL=4, SKIP=6, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_wayland.vim](logs/test_wayland.console) | SKIP | ; SKIPPED test_wayland.vim: job feature missing |
| [test_winbar.vim](logs/test_winbar.console) | PASS | PASS=5, SKIP=3 |
| [test_winbuf_close.vim](logs/test_winbuf_close.console) | PASS | PASS=7 |
| [test_window_cmd.vim](logs/test_window_cmd.console) | FAIL | FAIL=9, PASS=60, SKIP=13, ABORT=1, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_window_id.vim](logs/test_window_id.console) | PASS | PASS=3 |
| [test_windows_home.vim](logs/test_windows_home.console) | SKIP | ; SKIPPED test_windows_home.vim: only works on MS-Windows |
| [test_winfixbuf.vim](logs/test_winfixbuf.console) | FAIL | PASS=122, FAIL=18, SKIP=4 |
| [test_wnext.vim](logs/test_wnext.console) | PASS | PASS=2 |
| [test_wordcount.vim](logs/test_wordcount.console) | PASS | PASS=1 |
| [test_writefile.vim](logs/test_writefile.console) | FAIL | FAIL=8, ABORT=1, PASS=20, SKIP=6 |
| [test_xdg.vim](logs/test_xdg.console) | FAIL | FAIL=3, SKIP=1 |
| [test_xxd.vim](logs/test_xxd.console) | SKIP | ; SKIPPED test_xxd.vim: xxd program missing |

## 失敗・未解決事項

実行できるはずの編集コアや Vim9 にも失敗があるため、上流全体と互換とは判断できません。次は実測された例です。原因を確定していないものを OS 仕様差に分類していません。

| テスト | 実測エラー（抜粋） |
|---|---|
| test_options_all.vim の準備 | {'exit_code': 0, 'generated': False, 'errors': '\nError: Vim:E492: Not an editor command: \t  endif in command line..script E:\\X68_DEV\\projects\\vim\\t\\src\\testdir\\portgen.vim[4]..E:\\X68_DEV\\projects\\vim\\t\\src\\testdir\\util\\gen_opt_test.vim, line 507\n'}。生成されず実行できなかったため INCOMPLETE。OS 仕様による除外ではありません。 |
| test_assert.vim / Test_assert_equal_typed() | Caught exception in Test_assert_equal_typed(): Vim(call):E484: Can't open file Xerrors @ Test_assert_equal_typed, line 7 |
| test_bufline.vim / Test_appendbufline_no_E315() | Caught exception in Test_appendbufline_no_E315(): Vim(call):E484: Can't open file Xerror @ Test_appendbufline_no_E315, line 22 |
| test_filetype.vim / Test_al_file() | Test_al_file line 6: Expected 'al' but got ''; Test_al_file line 12: Expected 'al' but got ''; Test_al_file line 18: Expected 'perl' but got ''; Test_al_file line 24: Expected 'al' but got ''; Test_al_file line 30: Expected 'perl' but got ''; Test_al_file line 36: Expected 'perl' but got ''; Test_al_file line 44: Expected 'perl' but got '' |
| test_vim9_expr.vim / Test_expr9_dict() | Caught exception in Test_expr9_dict(): Vim:E492: Not an editor command:     call delete(fname) @ Test_expr9_dict[85]..<SNR>9_CheckDefAndScriptSuccess[1]..<SNR>9_CheckDefSuccess, line 10 |
| test_vim9_class.vim / Test_Object_Compare_With_Nesting_Objects() | Process ended before test completion: exit=timeout; no progress limit=45s |

これらの解決には、子プロセス起動・パス／ファイル操作・画面寸法・Vim9 実行時・メモリ制限・エミュレータ実装の個別の切り分けが必要です。今回の依頼ではテスト実行と結果記録を行い、失敗を隠す期待値変更や製品コードの修正は行っていません。

## 証拠データと再実行

- results.json: ファイル／関数ごとの判定、失敗・スキップの原文。cases.csv: 表計算等で絞り込める一覧。
- attempts.json: 各起動の終了コードと全イベント。logs/*.console: 実測コンソール。logs/*.messages / *.test.log: 上流の記録。logs/*.events.json: 各関数の assert 結果。旧形式の実測出力は logs/*.actual。
- manifest.json: 全対象、除外、版、バイナリハッシュ。runtest.patch / xxd-x68k.patch: テスト環境側の差分。
- make test: 上流テストを再実行し、失敗が残っていれば非ゼロで終了。make check: 従来の移植確認15項目。両者は別の検証です。
- run68x ではハードウェア・実機時間・実機コンソールを保証しません。XM6 上の日本語入力確認は ../japanese/README.md を参照してください。
