# ヘルプ初回表示と構文強調の調査（2026-11-30）

## 原因と修正

対象はVim 9.2.1428、上流コミット afbacaf4176261df7fb95e46610b6b26d3429860。
修正前の実行ファイルをbefore.x、元の構文定義をbefore-help.vim / before-vim.vimに保存した。

上流のhelp.vimは、Vim/Vim9のコード例のために約3600行のsyntax/vim.vimを二度読み込む。
さらにLua/Python等の構文定義も読み込む。診断用の+profileビルドで、ヘルプ定義の読み込み
4.88秒中、Vim定義が4.72秒を占めることをrun68xで確認した（profile/LOAD.LOG）。
これは入れ子の時間を含む値であり、各スクリプトの合計を足し合わせるものではない。
二度目のincludeは上流がsilent!で抑制するE403をv:errmsgに残していた。

この移植は12MiBでの常駐量とCP932対応のため、構文定義にBT正規表現を使用する。
上流ヘルプの多数の選択・後読みパターンは、多くの行・文字位置を走査していた。

修正内容:

- Human68k用の小さなhelp.vimとhelpcode.vimを用意。タグ、リンク、見出し、オプション、
  コマンド、注意語、コード例の基本的な色分けを提供する。
- BTコンパイラでは、構文・ファイル用パターンにも既存の必須文字列の抽出を使う。
  必須文字列がない行を先に除外し、不要なバックトラッキングを避ける。
- CP932の単一バイト検索をインラインの文字幅表で走査し、ASCIIごとの長さ関数呼び出しを減らす。
  大小文字無視の検索でも、CP932にUTF-8デコーダを呼び出さない。
  2バイト文字の後半を独立したASCIIとして検索しない境界は維持する。
- filetype.vimのDetectFromName/DetectFromExtは、先行規則でファイルタイプが確定済みなら
  呼び出さない。ヘルプの判定後に大きなdist/ft.vimの表を読み込む必要をなくした。
- Windows/MSYSをまたいだ生成で混在改行にならないよう、ランタイムの出力はUTF-8/LFに統一した。

上流原本は変更していない。C側はprepare.pyから再生成し、構文定義はruntime/syntaxの
ソースを使用する。差分はpatches/vim-x68k.patch / patches/runtime-x68k.patch。
make deployで実行ファイルとランタイムを配置する。

XM6の標準パレットではCommentのANSI青（ctermfg=4）が背景と同化し、コード例が
見えなくなることも確認した。helpExample、helpCommand、x68HelpCommentを、既に見える
見出し色PreProcへリンクした。通常設定のbackground=lightは変更しない。
変更前の診断はbefore-color-hcolor.txt、表示は最終XM6画面を参照する。

## 強調表示の範囲

上流ヘルプの完全なVim言語解析、埋め込みLua/Python、色見本の全グループ、concealや
help_example_languagesによる任意の言語追加は、この軽量なヘルプ定義には含まない。
コード例は行頭の識別子、数値、文字列、行頭コメントの基本的な分類になる。
通常のVimファイルを編集するときのsyntax/vim.vimは維持する。

これはOSによる実装不能という判定ではなく、MC68000 10MHzと通常の時間制限で
ヘルプを読めるようにするためのランタイムの範囲調整である。
ヘルプ本文・タグ・検索・ジャンプのデータは公式のものを使用する。

redrawtimeは既定の2000のまま。ユーザーのvimrc、AUTOEXEC、マッピングに回避設定を加えていない。
計時範囲は移植側で変更している。上流のウィンドウ描画全体に対する時計を、
再描画中の正規表現照合の累積時間に変更した。2000ミリ秒をパターンごとに与える方式ではない。
入れ子の照合は重複加算せず、通常の対話的検索の時間制限は従来の実時間のまま。
画面描画全体が2秒以内になるという意味ではない。IOCSの時計の分解能は10ミリ秒。

XM6の診断ビルドでは、helphelp.txtの1画面の描画全体が246cs（2.46秒）、
照合229回の合計は34cs（0.34秒）だった。2.12秒は照合以外に使われ、従来の2秒制限を
本文描画だけで消費していた。xm6-budget.logとbudget-probe-os.c / budget-probe.xに根拠を保存。
診断ビルドの記録は配布版と区別し、配布版では計測ログを生成しない。

コード例のsyn keywordは、containedでも本文の全単語の切り出しを発生させるため、
行頭などに限定したsyn matchへ変更した。再同期も固定40行の解析から、
例の開始・非字下げ行の境界を使う方法に変更した。最大探索は500行であり、
非常に長い独自ヘルプの例の完全な再同期を保証するものではない。

## 自動試験

make checkにヘルプの読み込み、タグ移動と復帰、リンク／オプション／注意語／コード例の色分類を追加。
CP932の「ソ」（後半0x5c）をバックスラッシュと誤認しない検索、大小文字無視、半角カナの境界も確認する。
タイマーは製品のos_x68k.oへ直接リンクしたC試験で、描画間隔の除外、累積超過、入れ子、通常検索を確認する。
make checkは終了コード0、全22項目成功。
チェックの結果はcheck-color.log（色修正前はcheck-final.log） / check-results.json、制御条件をそろえたrun68xの比較は
benchmark.jsonとbench-before / bench-afterに保存する。

benchmark.pyはWindows版Pythonで実行する。run68xの数値をXM6の実時間として扱わない。
全323ファイルの過去のmake test結果は従来のupstream-suiteに保持し、今回の関連ファイルの
実行結果と区別する。

## 配布版の関連上流テスト

upstream-budget は配布版と同一ハッシュの固定バイナリによる再実行（ヘルプの色リンクを最終調整する前）。
5ファイルすべて終了コード0、189成功・7スキップ・失敗0・未完了0。
manifest.json、attempts.json、生ログ、test-summary.jsonに保存した。

| 上流ファイル | 成功 | スキップ |
|---|---:|---:|
| test_regexp_latin | 36 | 0 |
| test_regexp_utf8 | 30 | 0 |
| test_syntax | 30 | 3 |
| test_help | 15 | 1 |
| test_filetype | 78 | 3 |

スキップ理由は次の通り。

- Test_syntax_c: 上流のスクリーンダンプを採取する端末試験設備がない。
- Test_syntime / Test_syntime_completion: 配布構成は+profileなし。OSによる実装不能ではない。
- Test_helptag_cmd_readonly: Unixの権限による書き込み拒否を前提とする。
- Test_backup_strip: 拡張子に11個の末尾チルダを作成し、Human68kの3バイト制限を超える。
- Test_pacmanlog_long_extension: log-20250123の11バイト拡張子は作成できない。短い対応形式は別項目で成功。
- Test_cucumber_code_injection: 配布構成はRuby連携なし。

色リンクのみの最終変更後は、upstream-colorでtest_help / test_syntaxを再実行し、
45成功・4スキップ・失敗0、両ファイル終了コード0を確認した。こちらのmanifestは
実行ファイルと最終ランタイム双方のハッシュがrelease.jsonと一致する。
Latin/UTF-8正規表現・ファイルタイプの実装は色調整から変更していない。

upstream-final / upstream-runtimeは調整途中の別ハッシュであり、配布版の結果に合算しない。
今回、全323ファイルのmake testは再実行していない。以前の全件成功記録を現在版の全件結果とは扱わない。

## run68xの比較

同じホストで順番に実行した制御試験（benchmark.json）。defaults.vimとCP932、
redrawtime=2000を用いる。端末・エミュレータの違いがあるのでXM6の秒数への換算はしない。

| 処理 | 修正前 | 配布版 |
|---|---:|---:|
| 初回help処理 | 6.65秒 | 0.58秒 |
| redraw! | 0.65秒 | 0.06秒 |
| v:errmsg | E403 | 空 |

配布版のSHA256は `377292e716bbfa5a8bd32dd290241f12db173a1a4146bab3ab1588d6b6967350`。
ランタイムのハッシュはrelease.json。make deployでshared/vim.xとshared/VIMへ配置した。

## XM6で通常設定の表示・操作を確認

XM6 TypeG 3.38 / EXPERT / MC68000 10MHz / RAM 12MiB / Human68k 3.02。
WindrvXMのA:共有ドライブから、引数を付けずに `vim` を実入力して起動した。
通常のdefaults.vim、構文強調有効、redrawtime=2000、background=light、encoding=cp932。
vimrcやマッピングによる検証用設定は使っていない。

1. 初回 `:h` は警告なしで見出し・タグ・リンクを表示。最終色定義では39.155秒後の
   観察時に表示完了していた。これは入力から確認までの上限で、厳密な描画完了時刻ではない。
   以前の数分から短縮したが、10MHz上で即時表示になるという結果ではない。
2. Ctrl+Dでスクロール、ggで先頭へ移動。`/bars` を検索し、Ctrl+]で246行のタグへ移動、
   Ctrl+Tで10行へ復帰した。画面はverified-scroll / top / bars / return。
3. `:h help` で以前に時間超過したhelphelp.txtを表示し、Ctrl+Dで26行へ移動。
   最終色定義では例の `:help options` も背景と区別して読めることを確認した。
4. `:q`でヘルプを閉じ、`:h`で再表示。本文と色分けが戻り、時間超過の警告はない。
5. 最後に読み取り専用の `:so hs` でオプション・messages・scriptnamesを記録。
   このファイルは設定変更、マッピング、ナビゲーションを行わない（STATE.EX）。
   xm6-state.jsonでerror/warningは空、syntax/current_syntax=help、redrawtime=2000を確認した。
6. `:qa`でHuman68kへ正常復帰した。

verified-*画面は同じ配布バイナリ・色リンク最終調整前のランタイムによるリンク操作等の記録。
color-*画面はrelease.jsonと一致する最終ランタイムの再試験。
その他のrelease-* / ascii-* / compact-*等は調整途中であり、最終版の証拠には用いない。
HCPU.LOGを出す診断版と異なり、配布版では診断ログを生成していない。

![引数なしの通常起動](xm6-help-color-plain-command.jpg)
![最終ランタイムの初回ヘルプ](xm6-help-color-main-help.jpg)
![検索したタグへ移動](xm6-help-verified-bars.jpg)
![タグ移動から復帰](xm6-help-verified-return.jpg)
![コード例を含む詳細ヘルプ](xm6-help-color-example-visible.jpg)
![閉じたヘルプを再表示](xm6-help-color-reopened.jpg)
![Human68kへ正常復帰](xm6-help-color-finished.jpg)

