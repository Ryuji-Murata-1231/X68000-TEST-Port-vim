# Vim 上流テストスイート実行結果

確認日: 2026-11-30（日本時間）。未解決の失敗あり。make test は非ゼロ終了。失敗を OS 理由のスキップへ読み替えない。

## 実行条件

- Vim 9.2.1428, `afbacaf4176261df7fb95e46610b6b26d3429860`。
- vim.x SHA256: `443139262f0888145b87c7f28c777966ea2e998d898d19e8ae0d26e5c4192c05`。
- 実際の MC68000 / elf2x68k Newlib バイナリ、専用 run68x、12 MB RAM。ホスト版 Vim による代用なし。
- 323ファイル、8ワーカー、関数イベントの無進捗制限600秒。オプション生成器もターゲット Vim で実行。
- 通常モード -S runtest.vim で上流の assert とチェック関数を使用。TEST_MAY_FAIL は空。失敗関数の再試行による成功への置換なし。
- 各ワーカー名は srcN/testdir。子 Vim は毎回最新ビルド。生成 X* フィクスチャは次のファイルの前に清掃。正式な上流 runtime と filetype.vim を使用。
- 上流のテスト初期化は UTF-8。Human68k の画面が UTF-8 日本語を表示できるという意味ではない。
- Human68k の改行・権限属性・ファイル名制限・DOS シェルに合わせるフィクスチャ差分と、長い判定ループの進捗記録を platform-tests.patch に保存。assert の削除や失敗の無条件許可はしない。
- 旧形式 .in は上流 dotest.in で実行。比較時の CRLF→LF 正規化と生データ・ハッシュを保持。
- 過去の失敗は ../baseline-before-fixes、途中の CPU 修正後の記録は ../iteration-cpu-only。現在の集計は attempts.json だけから生成。

## 集計

| 単位 | 判定 | 数 |
|---|---|---:|
| ファイル | PASS | 217 |
| ファイル | SKIP | 61 |
| ファイル | FAIL | 45 |
| 関数・旧形式ケース | PASS | 6465 |
| 関数・旧形式ケース | SKIP | 1132 |
| 関数・旧形式ケース | TIMEOUT | 5 |
| 関数・旧形式ケース | ABORT | 4 |
| 関数・旧形式ケース | FAIL | 136 |

PASS は上流 assert 成功、SKIP は実行時の理由付き条件判定。FAIL / ABORT / TIMEOUT / INCOMPLETE / NOT_RUN は未解決として終了判定に含める。プロセスの終了コード0だけでは成功にしない。

## 修正した原因

[修正記録](../FIXES.md) に再現証拠と変更を保存。CMPA.W の CCR、DOS_FILES の拡張子欄、EXEC のレジスタ・ハンドル、標準 DUP/DUP2、BIND シェル展開、DOS 構文のフィルタと引用符、末尾区切り付き stat、読み取り専用バックアップ削除、スタック、IOCS 計時、タイマの typeahead 通知を修正した。

## 実行できないもの・条件による除外

| 要件 | Human68k の条件 |
|---|---|
| GUI | テキスト画面版という要求に従い含めない。 |
| PTY、job/channel、非同期プロセス、:terminal、画面ダンプ | 標準 Human68k / この Newlib に fork、PTY、POSIX 非同期パイプがない。DOS EXEC は同期実行。 |
| X11/Wayland、OS クリップボード、clientserver、Unix シグナル・ジョブ制御 | 対応する標準 OS API がない。 |
| ACL、所有者・グループ、xattr、リンク | 通常の Human68k ファイルシステムはこれらの Unix 属性・リンク機構を持たない。読み取り専用属性を使用。 |
| 巨大ファイル test_largefile | 4,000,000,000 byte を作成する手動専用テスト。Newlib off_t は符号付き32ビット。上流の通常対象にも含まれない。 |
| 別 OS 固有試験 | CheckUnix / Windows / macOS 等の上流判定に従う。has(unix) は偽、has(human68k) は真。 |

Normal ビルドで無効なオプション機能、組み込み言語、未導入の外部ツールは永久的な実装不可能とは区別する。上流スキップの原文は cases.csv / results.json に全件記録。計時機能 reltime / timers は実装済み。
test_expand_dllpath は対応 *dll オプションがない場合に関数を生成しない上流ソース条件として記録する。

| スキップ分類 | 記録数 |
|---|---:|
| PTY・非同期 job/channel 等（現行 Human68k/Newlib 構成に API なし） | 757 |
| ビルド機能が無効（OS 上永久に実装不可能という意味ではない） | 163 |
| 別 OS 固有のテスト（Human68k は Unix/Windows/macOS ではない） | 154 |
| 上流の個別条件（原文を参照） | 49 |
| GUI・OS クリップボード（要求範囲外／Human68k 標準 API なし） | 45 |
| 外部プログラム要件（未導入／実行検出・シェル連携の制限） | 14 |
| タイマ・計時・プロファイル（現行移植で未実装／無効） | 7 |

## ファイル別の結果

| ファイル | 判定 | 関数内訳・読み込み時の理由 |
|---|---|---|
| [test10.in](logs/test10.console) | PASS |  |
| [test20.in](logs/test20.console) | PASS |  |
| [test21.in](logs/test21.console) | PASS |  |
| [test22.in](logs/test22.console) | PASS |  |
| [test23.in](logs/test23.console) | PASS |  |
| [test24.in](logs/test24.console) | PASS |  |
| [test25.in](logs/test25.console) | PASS |  |
| [test26.in](logs/test26.console) | PASS |  |
| [test27.in](logs/test27.console) | PASS |  |
| [test28.in](logs/test28.console) | PASS |  |
| [test29.in](logs/test29.console) | PASS |  |
| [test_arabic.vim](logs/test_arabic.console) | SKIP | ; SKIPPED test_arabic.vim: arabic feature missing |
| [test_arglist.vim](logs/test_arglist.console) | PASS | PASS=24, SKIP=2 |
| [test_assert.vim](logs/test_assert.console) | PASS | PASS=26, SKIP=1 |
| [test_autochdir.vim](logs/test_autochdir.console) | PASS | PASS=5 |
| [test_autocmd.vim](logs/test_autocmd.console) | FAIL | PASS=142, SKIP=34, TIMEOUT=1, ABORT=1; PROCESS_ABORT=2 |
| [test_autoload.vim](logs/test_autoload.console) | PASS | PASS=3 |
| [test_backspace_opt.vim](logs/test_backspace_opt.console) | PASS | PASS=3 |
| [test_backup.vim](logs/test_backup.console) | PASS | PASS=5 |
| [test_balloon.vim](logs/test_balloon.console) | SKIP | ; SKIPPED test_balloon.vim: balloon_eval_term feature missing |
| [test_balloon_gui.vim](logs/test_balloon_gui.console) | SKIP | ; SKIPPED test_balloon_gui.vim: only works in the GUI |
| [test_behave.vim](logs/test_behave.console) | PASS | PASS=3 |
| [test_blob.vim](logs/test_blob.console) | PASS | PASS=34 |
| [test_blockedit.vim](logs/test_blockedit.console) | PASS | PASS=5 |
| [test_breakindent.vim](logs/test_breakindent.console) | PASS | PASS=31, SKIP=22 |
| [test_buffer.vim](logs/test_buffer.console) | PASS | PASS=24, SKIP=5 |
| [test_bufline.vim](logs/test_bufline.console) | PASS | PASS=12, SKIP=1 |
| [test_bufwintabinfo.vim](logs/test_bufwintabinfo.console) | PASS | PASS=8 |
| [test_cd.vim](logs/test_cd.console) | PASS | PASS=13, SKIP=4 |
| [test_cdo.vim](logs/test_cdo.console) | PASS | PASS=3 |
| [test_changedtick.vim](logs/test_changedtick.console) | PASS | PASS=6 |
| [test_changelist.vim](logs/test_changelist.console) | PASS | PASS=4 |
| [test_channel.vim](logs/test_channel.console) | SKIP | ; SKIPPED test_channel.vim: channel feature missing |
| [test_charsearch.vim](logs/test_charsearch.console) | PASS | PASS=5 |
| [test_charsearch_utf8.vim](logs/test_charsearch_utf8.console) | PASS | PASS=1 |
| [test_checkpath.vim](logs/test_checkpath.console) | PASS | PASS=4 |
| [test_cindent.vim](logs/test_cindent.console) | PASS | PASS=69 |
| [test_cjk_linebreak.vim](logs/test_cjk_linebreak.console) | PASS | PASS=7 |
| [test_clientserver.vim](logs/test_clientserver.console) | SKIP | ; SKIPPED test_clientserver.vim: job feature missing |
| [test_clipmethod.vim](logs/test_clipmethod.console) | SKIP | ; SKIPPED test_clipmethod.vim: job feature missing |
| [test_close_count.vim](logs/test_close_count.console) | PASS | PASS=4 |
| [test_cmd_lists.vim](logs/test_cmd_lists.console) | PASS | PASS=1 |
| [test_cmdline.vim](logs/test_cmdline.console) | FAIL | PASS=128, SKIP=52, FAIL=1 |
| [test_cmdmods.vim](logs/test_cmdmods.console) | PASS | PASS=3 |
| [test_cmdwin.vim](logs/test_cmdwin.console) | PASS | PASS=25, SKIP=6 |
| [test_command_count.vim](logs/test_command_count.console) | PASS | PASS=5 |
| [test_comments.vim](logs/test_comments.console) | PASS | PASS=12 |
| [test_comparators.vim](logs/test_comparators.console) | PASS | PASS=1 |
| [test_compiler.vim](logs/test_compiler.console) | PASS | SKIP=4, PASS=5 |
| [test_conceal.vim](logs/test_conceal.console) | PASS | PASS=3, SKIP=11 |
| [test_const.vim](logs/test_const.console) | PASS | PASS=12 |
| [test_cpoptions.vim](logs/test_cpoptions.console) | PASS | PASS=45, SKIP=1 |
| [test_crash.vim](logs/test_crash.console) | SKIP | ; SKIPPED test_crash.vim: cannot make screendumps |
| [test_crypt.vim](logs/test_crypt.console) | PASS | PASS=14, SKIP=15 |
| [test_cscope.vim](logs/test_cscope.console) | SKIP | ; SKIPPED test_cscope.vim: cscope feature missing |
| [test_cursor_func.vim](logs/test_cursor_func.console) | PASS | PASS=17, SKIP=1 |
| [test_cursorline.vim](logs/test_cursorline.console) | PASS | SKIP=6, PASS=4 |
| [test_curswant.vim](logs/test_curswant.console) | PASS | PASS=1, SKIP=1 |
| [test_debugger.vim](logs/test_debugger.console) | SKIP | ; SKIPPED test_debugger.vim: cannot run Vim in a terminal window |
| [test_delete.vim](logs/test_delete.console) | PASS | PASS=4, SKIP=4 |
| [test_diffmode.vim](logs/test_diffmode.console) | PASS | SKIP=33, PASS=57 |
| [test_digraph.vim](logs/test_digraph.console) | PASS | PASS=12, SKIP=4 |
| [test_display.vim](logs/test_display.console) | PASS | SKIP=15, PASS=7 |
| [test_edit.vim](logs/test_edit.console) | PASS | PASS=72, SKIP=18 |
| [test_environ.vim](logs/test_environ.console) | PASS | PASS=5, SKIP=1 |
| [test_erasebackword.vim](logs/test_erasebackword.console) | PASS | PASS=1 |
| [test_escaped_glob.vim](logs/test_escaped_glob.console) | PASS | SKIP=1, PASS=1 |
| [test_eval_stuff.vim](logs/test_eval_stuff.console) | PASS | PASS=43, SKIP=2 |
| [test_ex_delete.vim](logs/test_ex_delete.console) | PASS | PASS=5 |
| [test_ex_equal.vim](logs/test_ex_equal.console) | PASS | PASS=1 |
| [test_ex_mode.vim](logs/test_ex_mode.console) | PASS | PASS=18, SKIP=3 |
| [test_ex_undo.vim](logs/test_ex_undo.console) | PASS | PASS=1 |
| [test_ex_z.vim](logs/test_ex_z.console) | PASS | PASS=4 |
| [test_excmd.vim](logs/test_excmd.console) | PASS | SKIP=9, PASS=26 |
| [test_exec_while_if.vim](logs/test_exec_while_if.console) | PASS | PASS=1 |
| [test_execute_func.vim](logs/test_execute_func.console) | PASS | PASS=10, SKIP=1 |
| [test_exists.vim](logs/test_exists.console) | PASS | PASS=3 |
| [test_exists_autocmd.vim](logs/test_exists_autocmd.console) | PASS | PASS=1 |
| [test_exit.vim](logs/test_exit.console) | PASS | PASS=3 |
| [test_expand.vim](logs/test_expand.console) | PASS | PASS=9 |
| [test_expand_dllpath.vim](logs/test_expand_dllpath.console) | SKIP | ; SOURCE CONDITION: luadll/perldll/pythondll/pythonthreedll/rubydll/tcldll option not supported; upstream s:generate_test_if_exists() generated no Test_ functions |
| [test_expand_func.vim](logs/test_expand_func.console) | PASS | PASS=7 |
| [test_expr.vim](logs/test_expr.console) | PASS | PASS=38 |
| [test_expr_utf8.vim](logs/test_expr_utf8.console) | PASS | PASS=2 |
| [test_file_perm.vim](logs/test_file_perm.console) | PASS | PASS=1 |
| [test_file_size.vim](logs/test_file_size.console) | PASS | PASS=1, SKIP=1 |
| [test_filechanged.vim](logs/test_filechanged.console) | PASS | SKIP=4, PASS=3 |
| [test_filecopy.vim](logs/test_filecopy.console) | PASS | PASS=2, SKIP=2 |
| [test_fileformat.vim](logs/test_fileformat.console) | PASS | PASS=6 |
| [test_filetype.vim](logs/test_filetype.console) | FAIL | PASS=77, SKIP=3, FAIL=1 |
| [test_filter_cmd.vim](logs/test_filter_cmd.console) | FAIL | PASS=6, FAIL=1 |
| [test_filter_map.vim](logs/test_filter_map.console) | PASS | PASS=18 |
| [test_find_complete.vim](logs/test_find_complete.console) | PASS | PASS=1, SKIP=1 |
| [test_findfile.vim](logs/test_findfile.console) | PASS | PASS=11, SKIP=2 |
| [test_fixeol.vim](logs/test_fixeol.console) | PASS | PASS=2 |
| [test_flatten.vim](logs/test_flatten.console) | PASS | PASS=4 |
| [test_float_func.vim](logs/test_float_func.console) | PASS | PASS=28 |
| [test_fnameescape.vim](logs/test_fnameescape.console) | PASS | PASS=1 |
| [test_fnamemodify.vim](logs/test_fnamemodify.console) | PASS | PASS=3 |
| [test_fold.vim](logs/test_fold.console) | PASS | PASS=64, SKIP=6 |
| [test_format.vim](logs/test_format.console) | PASS | PASS=6 |
| [test_function_lists.vim](logs/test_function_lists.console) | PASS | PASS=2 |
| [test_functions.vim](logs/test_functions.console) | FAIL | PASS=114, SKIP=33, FAIL=1 |
| [test_ga.vim](logs/test_ga.console) | PASS | PASS=1 |
| [test_getcwd.vim](logs/test_getcwd.console) | PASS | PASS=3 |
| [test_gettext.vim](logs/test_gettext.console) | SKIP | ; SKIPPED test_gettext.vim: gettext feature missing |
| [test_gettext_cp1251.vim](logs/test_gettext_cp1251.console) | SKIP | ; SKIPPED test_gettext_cp1251.vim: gettext feature missing |
| [test_gettext_make.vim](logs/test_gettext_make.console) | SKIP | ; SKIPPED test_gettext_make.vim: gettext feature missing |
| [test_gettext_utf8.vim](logs/test_gettext_utf8.console) | SKIP | ; SKIPPED test_gettext_utf8.vim: gettext feature missing |
| [test_getvar.vim](logs/test_getvar.console) | PASS | PASS=6 |
| [test_gf.vim](logs/test_gf.console) | PASS | PASS=10 |
| [test_glob2regpat.vim](logs/test_glob2regpat.console) | PASS | PASS=2 |
| [test_global.vim](logs/test_global.console) | PASS | PASS=8, SKIP=2 |
| [test_gn.vim](logs/test_gn.console) | PASS | PASS=4 |
| [test_goto.vim](logs/test_goto.console) | PASS | PASS=26 |
| [test_gui.vim](logs/test_gui.console) | SKIP | ; SKIPPED test_gui.vim: cannot start the GUI |
| [test_gui_init.vim](logs/test_gui_init.console) | SKIP | ; SKIPPED test_gui_init.vim: cannot start the GUI |
| [test_hardcopy.vim](logs/test_hardcopy.console) | PASS | PASS=3, SKIP=8 |
| [test_help.vim](logs/test_help.console) | PASS | PASS=15, SKIP=1 |
| [test_help_tagjump.vim](logs/test_help_tagjump.console) | PASS | PASS=3 |
| [test_hide.vim](logs/test_hide.console) | PASS | PASS=1 |
| [test_highlight.vim](logs/test_highlight.console) | PASS | PASS=25, SKIP=28 |
| [test_history.vim](logs/test_history.console) | PASS | PASS=8 |
| [test_hlsearch.vim](logs/test_hlsearch.console) | PASS | PASS=3, SKIP=2 |
| [test_image.vim](logs/test_image.console) | SKIP | ; SKIPPED test_image.vim: image feature missing |
| [test_iminsert.vim](logs/test_iminsert.console) | PASS | SKIP=3, PASS=3 |
| [test_increment.vim](logs/test_increment.console) | PASS | PASS=48 |
| [test_increment_dbcs.vim](logs/test_increment_dbcs.console) | PASS | PASS=1 |
| [test_indent.vim](logs/test_indent.console) | PASS | PASS=14, SKIP=3 |
| [test_input.vim](logs/test_input.console) | PASS | PASS=7 |
| [test_ins_complete.vim](logs/test_ins_complete.console) | FAIL | PASS=119, FAIL=1, SKIP=21, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_ins_complete_no_halt.vim](logs/test_ins_complete_no_halt.console) | PASS | PASS=2 |
| [test_interrupt.vim](logs/test_interrupt.console) | PASS | PASS=1 |
| [test_job_fails.vim](logs/test_job_fails.console) | SKIP | SKIP=1 |
| [test_join.vim](logs/test_join.console) | PASS | PASS=6 |
| [test_json.vim](logs/test_json.console) | PASS | PASS=8 |
| [test_jumplist.vim](logs/test_jumplist.console) | PASS | PASS=4 |
| [test_lambda.vim](logs/test_lambda.console) | PASS | PASS=29, SKIP=1 |
| [test_langmap.vim](logs/test_langmap.console) | SKIP | ; SKIPPED test_langmap.vim: langmap feature missing |
| [test_let.vim](logs/test_let.console) | PASS | PASS=13 |
| [test_lineending.vim](logs/test_lineending.console) | PASS | PASS=1 |
| [test_lispindent.vim](logs/test_lispindent.console) | PASS | PASS=5 |
| [test_listchars.vim](logs/test_listchars.console) | PASS | PASS=7, SKIP=1 |
| [test_listdict.vim](logs/test_listdict.console) | FAIL | PASS=80, TIMEOUT=1, FAIL=1; PROCESS_ABORT=1 |
| [test_listener.vim](logs/test_listener.console) | PASS | PASS=29, SKIP=4 |
| [test_listlbr.vim](logs/test_listlbr.console) | PASS | PASS=18, SKIP=1 |
| [test_listlbr_utf8.vim](logs/test_listlbr_utf8.console) | PASS | PASS=15, SKIP=2 |
| [test_lua.vim](logs/test_lua.console) | PASS | PASS=1; SKIPPED test_lua.vim: lua feature missing |
| [test_makeencoding.vim](logs/test_makeencoding.console) | SKIP | ; SKIPPED test_makeencoding.vim: python program missing |
| [test_map_functions.vim](logs/test_map_functions.console) | PASS | PASS=12 |
| [test_mapping.vim](logs/test_mapping.console) | PASS | PASS=54, SKIP=11 |
| [test_marks.vim](logs/test_marks.console) | PASS | PASS=14 |
| [test_match.vim](logs/test_match.console) | PASS | PASS=12, SKIP=7 |
| [test_matchadd_conceal.vim](logs/test_matchadd_conceal.console) | PASS | PASS=10, SKIP=2 |
| [test_matchadd_conceal_utf8.vim](logs/test_matchadd_conceal_utf8.console) | PASS | PASS=1 |
| [test_matchfuzzy.vim](logs/test_matchfuzzy.console) | FAIL | PASS=8, SKIP=1, FAIL=1 |
| [test_memory_usage.vim](logs/test_memory_usage.console) | SKIP | ; SKIPPED test_memory_usage.vim: terminal feature missing |
| [test_menu.vim](logs/test_menu.console) | PASS | PASS=16, SKIP=3 |
| [test_messages.vim](logs/test_messages.console) | PASS | SKIP=24, PASS=11 |
| [test_method.vim](logs/test_method.console) | PASS | PASS=10 |
| [test_mksession.vim](logs/test_mksession.console) | PASS | PASS=53, SKIP=13 |
| [test_mksession_utf8.vim](logs/test_mksession_utf8.console) | PASS | PASS=2 |
| [test_modeless.vim](logs/test_modeless.console) | SKIP | ; SKIPPED test_modeless.vim: only works on Unix |
| [test_modeline.vim](logs/test_modeline.console) | FAIL | PASS=12, FAIL=10, SKIP=1 |
| [test_move.vim](logs/test_move.console) | PASS | PASS=1, SKIP=1 |
| [test_mswin_event.vim](logs/test_mswin_event.console) | SKIP | ; SKIPPED test_mswin_event.vim: only works on MS-Windows |
| [test_mzscheme.vim](logs/test_mzscheme.console) | SKIP | ; SKIPPED test_mzscheme.vim: mzscheme feature missing |
| [test_nested_function.vim](logs/test_nested_function.console) | PASS | PASS=3 |
| [test_netbeans.vim](logs/test_netbeans.console) | SKIP | ; SKIPPED test_netbeans.vim: netbeans_intg feature missing |
| [test_normal.vim](logs/test_normal.console) | FAIL | PASS=109, SKIP=9, FAIL=4 |
| [test_number.vim](logs/test_number.console) | PASS | PASS=12, SKIP=5 |
| [test_options.vim](logs/test_options.console) | FAIL | PASS=77, FAIL=8, SKIP=10 |
| [test_options_all.vim](logs/test_options_all.console) | FAIL | PASS=461, SKIP=1, FAIL=1 |
| [test_packadd.vim](logs/test_packadd.console) | FAIL | PASS=10, FAIL=1, SKIP=2 |
| [test_partial.vim](logs/test_partial.console) | PASS | PASS=18, SKIP=3 |
| [test_paste.vim](logs/test_paste.console) | PASS | SKIP=5, PASS=8 |
| [test_perl.vim](logs/test_perl.console) | SKIP | ; SKIPPED test_perl.vim: perl feature missing |
| [test_plugin_ccomplete.vim](logs/test_plugin_ccomplete.console) | PASS | SKIP=2, PASS=2 |
| [test_plugin_comment.vim](logs/test_plugin_comment.console) | PASS | PASS=29 |
| [test_plugin_csscomplete.vim](logs/test_plugin_csscomplete.console) | PASS | PASS=1, SKIP=1 |
| [test_plugin_glvs.vim](logs/test_plugin_glvs.console) | SKIP | SKIP=12 |
| [test_plugin_gnat.vim](logs/test_plugin_gnat.console) | PASS | PASS=1 |
| [test_plugin_helpcurwin.vim](logs/test_plugin_helpcurwin.console) | PASS | PASS=1 |
| [test_plugin_helptoc.vim](logs/test_plugin_helptoc.console) | PASS | PASS=1, SKIP=1 |
| [test_plugin_man.vim](logs/test_plugin_man.console) | PASS | PASS=6 |
| [test_plugin_matchit.vim](logs/test_plugin_matchit.console) | PASS | PASS=5 |
| [test_plugin_matchparen.vim](logs/test_plugin_matchparen.console) | SKIP | SKIP=7 |
| [test_plugin_netrw.vim](logs/test_plugin_netrw.console) | FAIL | SKIP=17, FAIL=11, PASS=14 |
| [test_plugin_osc52.vim](logs/test_plugin_osc52.console) | SKIP | ; SKIPPED test_plugin_osc52.vim: cannot run Vim in a terminal window |
| [test_plugin_phpcomplete.vim](logs/test_plugin_phpcomplete.console) | PASS | PASS=2 |
| [test_plugin_python3complete.vim](logs/test_plugin_python3complete.console) | SKIP | ; SKIPPED test_plugin_python3complete.vim: python3 feature missing |
| [test_plugin_rubycomplete.vim](logs/test_plugin_rubycomplete.console) | SKIP | ; SKIPPED test_plugin_rubycomplete.vim: ruby feature missing |
| [test_plugin_tar.vim](logs/test_plugin_tar.console) | SKIP | ; SKIPPED test_plugin_tar.vim: tar program not executable |
| [test_plugin_termdebug.vim](logs/test_plugin_termdebug.console) | SKIP | ; SKIPPED test_plugin_termdebug.vim: only works on Unix |
| [test_plugin_tohtml.vim](logs/test_plugin_tohtml.console) | PASS | PASS=2 |
| [test_plugin_tutor.vim](logs/test_plugin_tutor.console) | PASS | PASS=2, SKIP=1 |
| [test_plugin_vimball.vim](logs/test_plugin_vimball.console) | PASS | PASS=5 |
| [test_plugin_zip.vim](logs/test_plugin_zip.console) | SKIP | ; SKIPPED test_plugin_zip.vim: unzip program not executable |
| [test_plus_arg_edit.vim](logs/test_plus_arg_edit.console) | PASS | PASS=3 |
| [test_popup.vim](logs/test_popup.console) | PASS | PASS=36, SKIP=37 |
| [test_popupwin.vim](logs/test_popupwin.console) | PASS | PASS=64, SKIP=112 |
| [test_popupwin_textprop.vim](logs/test_popupwin_textprop.console) | PASS | SKIP=3, PASS=1 |
| [test_preview.vim](logs/test_preview.console) | PASS | PASS=5, SKIP=1 |
| [test_profile.vim](logs/test_profile.console) | SKIP | ; SKIPPED test_profile.vim: profile feature missing |
| [test_prompt_buffer.vim](logs/test_prompt_buffer.console) | SKIP | ; SKIPPED test_prompt_buffer.vim: channel feature missing |
| [test_put.vim](logs/test_put.console) | PASS | PASS=33, SKIP=2 |
| [test_python2.vim](logs/test_python2.console) | SKIP | ; SKIPPED test_python2.vim: python feature missing |
| [test_python3.vim](logs/test_python3.console) | SKIP | ; SKIPPED test_python3.vim: python3 feature missing |
| [test_pyx2.vim](logs/test_pyx2.console) | SKIP | ; SKIPPED test_pyx2.vim: python feature missing |
| [test_pyx3.vim](logs/test_pyx3.console) | SKIP | ; SKIPPED test_pyx3.vim: python3 feature missing |
| [test_quickfix.vim](logs/test_quickfix.console) | FAIL | PASS=149, FAIL=18, SKIP=7, TIMEOUT=1; PROCESS_ABORT=1 |
| [test_quotestar.vim](logs/test_quotestar.console) | SKIP | ; SKIPPED test_quotestar.vim: clipboard_working feature missing |
| [test_random.vim](logs/test_random.console) | PASS | PASS=3 |
| [test_recover.vim](logs/test_recover.console) | FAIL | SKIP=9, PASS=3, FAIL=1 |
| [test_regex_char_classes.vim](logs/test_regex_char_classes.console) | PASS | PASS=3 |
| [test_regexp_latin.vim](logs/test_regexp_latin.console) | FAIL | PASS=34, FAIL=2 |
| [test_regexp_utf8.vim](logs/test_regexp_utf8.console) | PASS | PASS=30 |
| [test_registers.vim](logs/test_registers.console) | FAIL | PASS=36, SKIP=9, FAIL=1 |
| [test_reltime.vim](logs/test_reltime.console) | PASS | PASS=1 |
| [test_remote.vim](logs/test_remote.console) | SKIP | ; SKIPPED test_remote.vim: clientserver feature missing |
| [test_rename.vim](logs/test_rename.console) | PASS | PASS=7 |
| [test_restricted.vim](logs/test_restricted.console) | FAIL | SKIP=2, PASS=3, FAIL=1 |
| [test_retab.vim](logs/test_retab.console) | PASS | PASS=4 |
| [test_ruby.vim](logs/test_ruby.console) | SKIP | ; SKIPPED test_ruby.vim: ruby feature missing |
| [test_scriptnames.vim](logs/test_scriptnames.console) | PASS | PASS=3 |
| [test_scroll_opt.vim](logs/test_scroll_opt.console) | PASS | PASS=37, SKIP=34 |
| [test_scrollbind.vim](logs/test_scrollbind.console) | PASS | PASS=2 |
| [test_search.vim](logs/test_search.console) | FAIL | SKIP=19, PASS=66, FAIL=1 |
| [test_search_stat.vim](logs/test_search_stat.console) | FAIL | FAIL=2, SKIP=7, PASS=3 |
| [test_searchpos.vim](logs/test_searchpos.console) | PASS | PASS=1 |
| [test_selectmode.vim](logs/test_selectmode.console) | SKIP | ; SKIPPED test_selectmode.vim: only works on Unix |
| [test_set.vim](logs/test_set.console) | PASS | PASS=4 |
| [test_sha256.vim](logs/test_sha256.console) | PASS | PASS=1 |
| [test_shell.vim](logs/test_shell.console) | FAIL | PASS=3, SKIP=6, FAIL=2 |
| [test_shift.vim](logs/test_shift.console) | PASS | PASS=11, SKIP=9 |
| [test_shortpathname.vim](logs/test_shortpathname.console) | SKIP | ; SKIPPED test_shortpathname.vim: only works on MS-Windows |
| [test_signals.vim](logs/test_signals.console) | SKIP | ; SKIPPED test_signals.vim: only works on Unix |
| [test_signs.vim](logs/test_signs.console) | PASS | PASS=20, SKIP=2 |
| [test_sleep.vim](logs/test_sleep.console) | PASS | PASS=1 |
| [test_smartindent.vim](logs/test_smartindent.console) | PASS | PASS=11 |
| [test_sort.vim](logs/test_sort.console) | PASS | PASS=19 |
| [test_sound.vim](logs/test_sound.console) | SKIP | ; SKIPPED test_sound.vim: sound feature missing |
| [test_source.vim](logs/test_source.console) | FAIL | PASS=14, SKIP=1, FAIL=1 |
| [test_source_utf8.vim](logs/test_source_utf8.console) | PASS | PASS=3 |
| [test_spell.vim](logs/test_spell.console) | FAIL | PASS=36, FAIL=6, SKIP=4, ABORT=2 |
| [test_spell_utf8.vim](logs/test_spell_utf8.console) | PASS | PASS=15 |
| [test_spellfile.vim](logs/test_spellfile.console) | PASS | PASS=29 |
| [test_spellrare.vim](logs/test_spellrare.console) | PASS | PASS=1 |
| [test_stacktrace.vim](logs/test_stacktrace.console) | PASS | PASS=4, SKIP=1 |
| [test_startup.vim](logs/test_startup.console) | FAIL | PASS=37, SKIP=30, FAIL=2 |
| [test_startup_utf8.vim](logs/test_startup_utf8.console) | PASS | SKIP=3, PASS=1 |
| [test_stat.vim](logs/test_stat.console) | FAIL | SKIP=5, FAIL=1, PASS=5 |
| [test_statusline.vim](logs/test_statusline.console) | FAIL | PASS=23, SKIP=8, FAIL=1 |
| [test_statuslineopt.vim](logs/test_statuslineopt.console) | PASS | SKIP=9, PASS=8 |
| [test_substitute.vim](logs/test_substitute.console) | PASS | PASS=61, SKIP=1 |
| [test_suspend.vim](logs/test_suspend.console) | SKIP | SKIP=2 |
| [test_swap.vim](logs/test_swap.console) | PASS | PASS=11, SKIP=5 |
| [test_syn_attr.vim](logs/test_syn_attr.console) | PASS | PASS=2 |
| [test_syntax.vim](logs/test_syntax.console) | PASS | PASS=30, SKIP=3 |
| [test_system.vim](logs/test_system.console) | FAIL | FAIL=1, PASS=1, SKIP=6 |
| [test_tab.vim](logs/test_tab.console) | PASS | PASS=2 |
| [test_tabline.vim](logs/test_tabline.console) | PASS | PASS=10, SKIP=3 |
| [test_tabpage.vim](logs/test_tabpage.console) | PASS | PASS=25, SKIP=2 |
| [test_tabpanel.vim](logs/test_tabpanel.console) | SKIP | ; SKIPPED test_tabpanel.vim: tabpanel feature missing |
| [test_tagcase.vim](logs/test_tagcase.console) | PASS | PASS=2 |
| [test_tagfunc.vim](logs/test_tagfunc.console) | PASS | PASS=11 |
| [test_tagjump.vim](logs/test_tagjump.console) | PASS | PASS=40, SKIP=3 |
| [test_taglist.vim](logs/test_taglist.console) | PASS | PASS=12, SKIP=4 |
| [test_tcl.vim](logs/test_tcl.console) | SKIP | ; SKIPPED test_tcl.vim: tcl feature missing |
| [test_termcodes.vim](logs/test_termcodes.console) | SKIP | ; SKIPPED test_termcodes.vim: only works on Unix |
| [test_termencoding.vim](logs/test_termencoding.console) | SKIP | ; SKIPPED test_termencoding.vim: cannot make screendumps |
| [test_terminal.vim](logs/test_terminal.console) | SKIP | ; SKIPPED test_terminal.vim: terminal feature missing |
| [test_terminal2.vim](logs/test_terminal2.console) | SKIP | ; SKIPPED test_terminal2.vim: terminal feature missing |
| [test_terminal3.vim](logs/test_terminal3.console) | SKIP | ; SKIPPED test_terminal3.vim: terminal feature missing |
| [test_terminal_fail.vim](logs/test_terminal_fail.console) | SKIP | ; SKIPPED test_terminal_fail.vim: terminal feature missing |
| [test_textformat.vim](logs/test_textformat.console) | PASS | PASS=31 |
| [test_textobjects.vim](logs/test_textobjects.console) | PASS | PASS=22 |
| [test_textprop.vim](logs/test_textprop.console) | FAIL | PASS=86, SKIP=81, TIMEOUT=1, FAIL=1; PROCESS_ABORT=1 |
| [test_textprop2.vim](logs/test_textprop2.console) | PASS | PASS=15 |
| [test_timers.vim](logs/test_timers.console) | PASS | PASS=23, SKIP=5 |
| [test_true_false.vim](logs/test_true_false.console) | FAIL | PASS=2, FAIL=1 |
| [test_trycatch.vim](logs/test_trycatch.console) | FAIL | PASS=31, FAIL=1 |
| [test_tuple.vim](logs/test_tuple.console) | PASS | PASS=119 |
| [test_undo.vim](logs/test_undo.console) | FAIL | PASS=42, SKIP=1, FAIL=1 |
| [test_uniq.vim](logs/test_uniq.console) | PASS | PASS=5 |
| [test_unlet.vim](logs/test_unlet.console) | FAIL | PASS=6, FAIL=1 |
| [test_user_func.vim](logs/test_user_func.console) | PASS | PASS=36 |
| [test_usercommands.vim](logs/test_usercommands.console) | PASS | PASS=30, SKIP=1 |
| [test_utf8.vim](logs/test_utf8.console) | PASS | PASS=13, SKIP=3 |
| [test_utf8_comparisons.vim](logs/test_utf8_comparisons.console) | PASS | PASS=3 |
| [test_vartabs.vim](logs/test_vartabs.console) | SKIP | ; SKIPPED test_vartabs.vim: vartabs feature missing |
| [test_version.vim](logs/test_version.console) | PASS | PASS=2, SKIP=1 |
| [test_vim9_assign.vim](logs/test_vim9_assign.console) | FAIL | PASS=92, FAIL=1 |
| [test_vim9_builtin.vim](logs/test_vim9_builtin.console) | FAIL | PASS=409, SKIP=80, FAIL=3 |
| [test_vim9_class.vim](logs/test_vim9_class.console) | PASS | PASS=150 |
| [test_vim9_cmd.vim](logs/test_vim9_cmd.console) | PASS | PASS=73, SKIP=2 |
| [test_vim9_disassemble.vim](logs/test_vim9_disassemble.console) | FAIL | PASS=144, SKIP=2, FAIL=1 |
| [test_vim9_enum.vim](logs/test_vim9_enum.console) | PASS | PASS=67 |
| [test_vim9_expr.vim](logs/test_vim9_expr.console) | FAIL | PASS=86, SKIP=2, FAIL=3 |
| [test_vim9_fails.vim](logs/test_vim9_fails.console) | PASS | SKIP=2, PASS=1 |
| [test_vim9_func.vim](logs/test_vim9_func.console) | FAIL | PASS=178, FAIL=1, SKIP=8 |
| [test_vim9_generics.vim](logs/test_vim9_generics.console) | PASS | PASS=66 |
| [test_vim9_import.vim](logs/test_vim9_import.console) | FAIL | PASS=83, FAIL=6, SKIP=3 |
| [test_vim9_interface.vim](logs/test_vim9_interface.console) | FAIL | PASS=21, FAIL=1 |
| [test_vim9_python3.vim](logs/test_vim9_python3.console) | SKIP | ; SKIPPED test_vim9_python3.vim: python3 feature missing |
| [test_vim9_script.vim](logs/test_vim9_script.console) | PASS | PASS=162, SKIP=11 |
| [test_vim9_typealias.vim](logs/test_vim9_typealias.console) | PASS | PASS=45, SKIP=1 |
| [test_viminfo.vim](logs/test_viminfo.console) | PASS | PASS=39, SKIP=3 |
| [test_vimscript.vim](logs/test_vimscript.console) | FAIL | PASS=133, FAIL=1, SKIP=4 |
| [test_virtualedit.vim](logs/test_virtualedit.console) | PASS | PASS=30 |
| [test_visual.vim](logs/test_visual.console) | PASS | PASS=78, SKIP=6 |
| [test_wayland.vim](logs/test_wayland.console) | SKIP | ; SKIPPED test_wayland.vim: job feature missing |
| [test_winbar.vim](logs/test_winbar.console) | PASS | PASS=5, SKIP=3 |
| [test_winbuf_close.vim](logs/test_winbuf_close.console) | PASS | PASS=7 |
| [test_window_cmd.vim](logs/test_window_cmd.console) | FAIL | FAIL=10, PASS=59, SKIP=14, ABORT=1 |
| [test_window_id.vim](logs/test_window_id.console) | PASS | PASS=3 |
| [test_windows_home.vim](logs/test_windows_home.console) | SKIP | ; SKIPPED test_windows_home.vim: only works on MS-Windows |
| [test_winfixbuf.vim](logs/test_winfixbuf.console) | FAIL | PASS=138, FAIL=2, SKIP=4 |
| [test_wnext.vim](logs/test_wnext.console) | PASS | PASS=2 |
| [test_wordcount.vim](logs/test_wordcount.console) | PASS | PASS=1 |
| [test_writefile.vim](logs/test_writefile.console) | FAIL | SKIP=9, PASS=24, FAIL=2 |
| [test_xdg.vim](logs/test_xdg.console) | SKIP | SKIP=4 |
| [test_xxd.vim](logs/test_xxd.console) | FAIL | FAIL=18, SKIP=7 |

## 以前の161失敗・1未完了との照合

修正前の対象162ファイルを regression-audit.csv / regression-audit.json で個別照合した。現在の判定: PASS=113, FAIL=44, SKIP=5。

## 証拠と再実行

- make test: 上流全件を再実行し、未解決が残れば非ゼロ終了。make check: 移植確認16項目。
- results.json / cases.csv: 全ファイル・全関数の判定と理由。attempts.json: 各起動の終了コードと開始・終了・assert 記録。manifest.json: 対象・除外・上流版・バイナリハッシュ。
- logs/*.console / *.messages / *.test.log / *.events.json: 実測ログ。旧形式の生出力は *.actual。runtest.patch / platform-tests.patch / xxd-x68k.patch: テスト環境の差分。
- run68x は実コンソール・実機速度・ハードウェアを保証しない。XM6 の日本語入力確認は ../japanese/README.md。
