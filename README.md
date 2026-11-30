# Vim 9.2.1428 for X68000 / Human68k

[![X68000 build and check](https://github.com/Ryuji-Murata-1231/X68000-TEST-Port-vim/actions/workflows/x68k.yml/badge.svg)](https://github.com/Ryuji-Murata-1231/X68000-TEST-Port-vim/actions/workflows/x68k.yml)

GitHub Actionsでソースからのビルドと `make check` を自動実行します。[実行条件・取得できるログ・手動検証の範囲](CI.md)を参照してください。XM6の実操作確認は手動で行います。

公開リポジトリの[資材構成・実行用パッケージ・ソース展開と再ビルド手順](REPOSITORY.md)を参照してください。現行の実行用ZIPとデバッグ資材は[dist/](dist/)に格納しています。

Vim 公式の最新ソースを 2026-11-29 に取得し、elf2x68k Newlib 向けに移植したテキスト画面版です。
vi 風の別エディタではなく、公式 Vim 本体をコンパイルしています。GUI は含みません。

- 配置: E:\X68_DEV\projects\vim
- 上流: https://github.com/vim/vim
- コミット: afbacaf4176261df7fb95e46610b6b26d3429860 (9.2.1428)
- 取得ソース: E:\X68_DEV\sources\vim（原本を変更しません）
- CPU: MC68000。elf2x68k の既定 Newlib を使用し、XC ライブラリや FLOAT2.X は不要です。
- メモリ: 12 MB 構成を前提とします。32 KB の既定スタックを 1 MB に拡張しています。
- Human68k の CONFIG.SYS は `FILES=64` を推奨します。多数の変更済みバッファを扱うための設定で、変更後は再起動してください。

## ビルド・起動・配置

PowerShell から開発環境を使います。

~~~powershell
& E:\X68_DEV\scripts\x68.ps1 'cd /e/X68_DEV/projects/vim && make -j6'
& E:\X68_DEV\scripts\x68.ps1 'cd /e/X68_DEV/projects/vim && make run'
& E:\X68_DEV\scripts\x68.ps1 'cd /e/X68_DEV/projects/vim && make deploy'
~~~

開発 Bash 内では次のターゲットが使えます。

| コマンド | 内容 |
|---|---|
| make | vim.x、デバッグ用 vim.x.elf、外部差分ツール diff.x を生成 |
| make run | プロジェクト専用 run68x で Vim を起動 |
| make run ARGS=--version | run68x 上のバージョン・機能表示 |
| make run ARGS='-u NONE -i NONE -n file.txt' | 設定・viminfo・swap を使わず起動 |
| make deploy | vim.x・補助ツール・公式ランタイムをsharedへ配置 |
| make deploy-runtime | 公式 runtime を共有先 VIM ディレクトリへコピー |
| make check | 実際の vim.x を run68x で動かす移植確認24項目 |
| make test | Vim 上流テストスイートを実行し、失敗が残れば非ゼロで終了 |
| make clean | このプロジェクトの build と Vim バイナリを削除 |

XM6 の Human68k プロンプトでは A: の VIM を実行します。

~~~text
A:
VIM -u NONE -i NONE -n TEST.TXT
~~~

通常は VIM TEST.TXT で起動できます。i で挿入、Esc で Normal モード、:w で保存、:q で終了、:wq で保存して終了です。
標準テキスト画面を 96 桁・31 行として扱います。異なる画面寸法では :set columns=... lines=... で指定してください。

カーソルの表示・非表示命令が逆になっていた端末定義を修正しました。
通常の点滅カーソルを使用できます。[原因・回帰テスト・XM6確認](tests/cursor-visibility/README.md)を参照してください。


上下左右のカーソルキーとBackspaceを通常設定で使用できます。挿入モードではBackspaceで文字・改行を削除できます。[原因・修正・自動試験とXM6確認](tests/key-input/README.md)を参照してください。

## ランタイムと設定

`make deploy` はvim.xと公式ランタイム（共有先VIMディレクトリ）を一緒に配置します。通常はHuman68kで `vim` だけで起動できます。VIM/VIMRUNTIMEが未設定なら、実行ファイルの配置から隣のVIMディレクトリを自動検出します。明示した環境変数は優先します。手動で配置先を変える場合は次のように指定できます。

~~~text
SET VIMRUNTIME=A:\VIM
SET VIM=A:\VIM
VIM TEST.TXT
~~~

通常起動のE1187とランタイム探索を修正しました。[原因・回帰テスト・XM6の引数なし起動記録](tests/startup-defaults/README.md)を参照してください。

ヘルプの読み込み・文字走査・再同期を軽量化しました。X68000の再描画時の制限は、正規表現照合の累積時間で計測します（既定redrawtime=2000）。上流の描画全体に対する計時との違い、簡略化した色分け、検証結果は[ヘルプの調査記録](tests/help-performance/README.md)を参照してください。

既定のユーザー設定ファイルは $HOME/_vimrc です。-u A:\VIMRC のような明示指定も可能です。
ランタイムは取得した同じ上流コミットのものを使用し、ファイルタイプの自動判定には公式の filetype.vim と Vim9 ランタイムを使用します。Human68k のファイル名制限に収まらないスクリプト名や、外部ツール依存のプラグインまでは保証しません。

## 上流テストの結果

2026-11-30、同じ上流コミットの全323ファイルをX68000用 vim.x で実行し、`make test` は終了コード0で成功しました。ファイルはPASS=262 / 理由付きSKIP=61、ケースはPASS=6613 / SKIP=1134。失敗・異常終了・タイムアウト・未完了は0です。

元の161失敗・1未完了の計162ファイルを個別照合し、現在はPASS=157, SKIP=5です。

全323ファイルの結果はE509修正前のバイナリ（SHA256 `c2e520f1…`）での記録です。E509修正後のバイナリ（`93de5912…`）では `make check` 19項目と関連上流5ファイルを再実行し成功しました。全件の `make test` は今回再実行していません。[追加検証](tests/backup-default/README.md) を参照してください。

全結果と除外理由は [上流実行結果](tests/upstream-suite/README.md)、元の問題ファイルとの対応は [ファイル照合表](tests/upstream-suite/regression-audit.csv) と [関数照合表](tests/upstream-suite/regression-case-audit.csv)、原因と修正は [調査記録](tests/FIXES.md) に保存しています。

`make test` は上流原本を複製し、Human68kの名前・改行・権限・メモリ・DOSシェルへ適応したスイートを実行します。調整差分は platform-tests.patch / runtest.patch に保存し、失敗を許可して成功終了する処理はありません。GUI・PTY等のOS要件、12 MiBの物理メモリ上限、Normalビルドの無効機能を区別し、理由原文を全件記録しています。通常起動の修正後の `make check` は20項目すべて成功しました。

## 日本語と改行

XM6 と ASK68K 3.02 で「日本語」をローマ字入力・漢字変換して保存し、漢字1文字の削除・再保存・再読み込みまで確認しました。日本語入力環境の設定、キー操作、保存バイト列、画面は [日本語入力試験記録](tests/japanese/README.md)、修正後の同一バイナリでの再確認は [現在の記録](tests/japanese/current/README.md) を参照してください。

- 既定の `backupext=~` で上書き保存がE509になるバックアップ名の計算を修正しました。XM6で回避設定・マッピングなしの日本語実入力、検索置換、Undo/Redo、通常の `:w`、再読み込みを再確認しました。`.bak`への変更は不要です。[原因・修正・回帰テスト・XM6証拠](tests/backup-default/README.md) を参照してください。
- 既定の encoding は cp932（Shift JIS）。半角カナと全角文字の境界を専用に判定します。
- CP932 テキストの表示・編集・検索置換を対象にしています。Human68k のファイル名も CP932 です。
- regexpengine=0（自動選択）を使用します。CP932、および常駐量が多い自動コマンド・構文強調パターンは上流の BT エンジンを選択します。明示したエンジン 2 の CP932 検索は非対応です。
- LF と CRLF を検出・保持します。:set fileformat=unix / dos で変更できます。
- Newlib の自動改行変換を無効にし、Vim が改行とバイナリデータを管理します。
- GNU libiconv 1.19.1 を MC68000/Newlib 向けに静的リンクし、UTF-8/UTF-16/UTF-32 等のファイル変換と iconv() を利用できます。標準コンソールと日本語入力は CP932 を使用します。UTF-8 の全コンソール経路は未検証です。

## 利用できる主な機能

Normal／Insert／Visual、検索置換、複数バッファ、水平・垂直分割、タブ、Undo／Redo、永続 Undo、バックアップ、swap、マクロ・マッピング、Vim script／Vim9 script、内部 diff、構文強調などの Normal 構成です。
実際の検証項目と結果は tests/check.py と tests/results.json を参照してください。未検証の機能を含む詳細な境界は PORTING.md に記載しています。

外部コマンドは Human68k の同期起動 API を使用します。既定は shell=command.x、shellcmdflag=/c です。必要なら :set shell=A:\COMMAND.X 等に変更します。Human68k のシェルとコマンドがゲスト側に必要です。フィルタを使う場合は :set shelltemp とし、一時ファイル経由で使用してください。Unix の shell 構文や非同期プロセスは提供しません。

## run68x の専用修正

インストール済み run68x と取得した公式最新ソースでは、DOS WRITE の長さ 0 が単に成功を返し、ファイルを切り詰めませんでした。このため既存ファイルを短く上書きすると末尾が残ります。

tools/run68.exe はこの処理を修正した Windows ホスト用の専用ビルドです。make run と make check はこれを使用します。共通の E:\X68_DEV\emulators\run68x は変更しません。

- 原本: E:\X68_DEV\sources\run68x-vim-reference
- 再ビルド: PATH=/mingw64/bin:/usr/bin:$PATH python3 prepare_run68.py
- 取得コミットと差分: tools/run68-source.json、tools/run68-compat.patch
- ライセンス: tools/run68-LICENCE（GPL-2.0-or-later）

コンパイラ・Make・Python・Git・ホスト GCC は既存環境を使用します。configure、autoconf、ctags、xxd、ホスト版 Vim を新たに実行する必要はありません。これらのホスト開発ツールを X68000 上で実行する構成ではありません。

## ライセンス

Vim 本体と移植コードは Vim ライセンスに従います。VIM-LICENSE と上流 runtime/doc/uganda.txt を参照してください。GNU libiconv と diff.x に使用する LibXDiff は LGPL-2.1-or-later です。LIBICONV.json、licenses/libiconv-COPYING.LIB、patches/diff-x68k.patch、prepare_iconv.py、prepare_diff.py に取得元と再ビルド手順を保存しています。差し替えた libiconv での再リンク例: m68k-xelf-gcc -m68000 -Wl,--wrap=__divdf3 -Wl,--gc-sections -o vim-custom.x build/obj/*.o build/obj/xdiff/*.o /path/to/replacement-libiconv.a -lm。オブジェクトとライブラリの元ソースを保持しています。

ヘルプ性能修正版はmake check全22項目成功、関連する上流5ファイルは189成功・7スキップです。全323ファイルのmake testは今回再実行していません。[配布版の検証・除外理由](tests/help-performance/README.md)を参照してください。

混在する日本語の実入力でも、カーソル表示・移動・削除・改行・保存・再読み込みをXM6で確認しました。[今回の検証記録](tests/cursor-visibility/mixed-input/README.md)を参照してください。
