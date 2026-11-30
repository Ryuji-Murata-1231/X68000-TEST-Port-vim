# Vim 9.2.1428 for X68000 / Human68k

Vim 公式の最新ソースを 2026-11-29 に取得し、elf2x68k Newlib 向けに移植したテキスト画面版です。
vi 風の別エディタではなく、公式 Vim 本体をコンパイルしています。GUI は含みません。

- 配置: E:\X68_DEV\projects\vim
- 上流: https://github.com/vim/vim
- コミット: afbacaf4176261df7fb95e46610b6b26d3429860 (9.2.1428)
- 取得ソース: E:\X68_DEV\sources\vim（原本を変更しません）
- CPU: MC68000。elf2x68k の既定 Newlib を使用し、XC ライブラリや FLOAT2.X は不要です。
- メモリ: 12 MB 構成を前提とします。32 KB の既定スタックを 256 KB に拡張しています。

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
| make | vim.x とデバッグ用 vim.x.elf を生成 |
| make run | プロジェクト専用 run68x で Vim を起動 |
| make run ARGS=--version | run68x 上のバージョン・機能表示 |
| make run ARGS='-u NONE -i NONE -n file.txt' | 設定・viminfo・swap を使わず起動 |
| make deploy | E:\X68_DEV\shared\vim.x へコピー |
| make deploy-runtime | 公式 runtime を共有先 VIM ディレクトリへコピー |
| make check | 実際の vim.x を run68x で動かす機能検証 |
| make clean | このプロジェクトの build と Vim バイナリを削除 |

XM6 の Human68k プロンプトでは A: の VIM を実行します。

~~~text
A:
VIM -u NONE -i NONE -n TEST.TXT
~~~

通常は VIM TEST.TXT で起動できます。i で挿入、Esc で Normal モード、:w で保存、:q で終了、:wq で保存して終了です。
標準テキスト画面を 96 桁・31 行として扱います。異なる画面寸法では :set columns=... lines=... で指定してください。

## ランタイムと設定

実行ファイルだけで基本編集と Vim script が利用できます。:help、:syntax on、filetype 等のデータが必要な場合は make deploy-runtime を実行し、Human68k で設定してください。

~~~text
SET VIMRUNTIME=A:\VIM
SET VIM=A:\VIM
VIM TEST.TXT
~~~

既定のユーザー設定ファイルは $HOME/_vimrc です。-u A:\VIMRC のような明示指定も可能です。
ランタイムは取得した同じ上流コミットのものを使用し、ファイルタイプの自動判定には Human68k 用の軽量アダプタを適用します。一般的な拡張子以外は :setfiletype で指定してください。Human68k のファイル名制限に収まらないスクリプト名や、外部ツール依存のプラグインまでは保証しません。

## 日本語と改行

- 既定の encoding は cp932（Shift JIS）。半角カナと全角文字の境界を専用に判定します。
- CP932 テキストの表示・編集・検索置換を対象にしています。Human68k のファイル名も CP932 です。
- CP932 で動作を確認した従来の正規表現エンジンを既定にしています（regexpengine=1）。エンジン 2 の CP932 検索は非対応です。
- LF と CRLF を検出・保持します。:set fileformat=unix / dos で変更できます。
- Newlib の自動改行変換を無効にし、Vim が改行とバイナリデータを管理します。
- UTF-8 の内部編集自体は上流機能ですが、Human68k コンソールへの UTF-8→CP932 変換や iconv は実装していません。UTF-8 日本語の画面表示は対象外です。

## 利用できる主な機能

Normal／Insert／Visual、検索置換、複数バッファ、水平・垂直分割、タブ、Undo／Redo、永続 Undo、バックアップ、swap、マクロ・マッピング、Vim script／Vim9 script、内部 diff、構文強調などの Normal 構成です。
実際の検証項目と結果は tests/check.py と tests/results.json を参照してください。未検証の機能を含む詳細な境界は PORTING.md に記載しています。

外部コマンドは Human68k の同期起動 API を使用します。既定は shell=command.x、shellcmdflag=/c です。必要なら :set shell=A:\COMMAND.X 等に変更します。Human68k のシェルとコマンドがゲスト側に必要です。フィルタを使う場合は :set shelltemp とし、一時ファイル経由で使用してください。Unix の shell 構文や非同期プロセスは提供しません。

## run68x の専用修正

インストール済み run68x と取得した公式最新ソースでは、DOS WRITE の長さ 0 が単に成功を返し、ファイルを切り詰めませんでした。このため既存ファイルを短く上書きすると末尾が残ります。

tools/run68.exe はこの処理を修正した Windows ホスト用の専用ビルドです。make run と make check はこれを使用します。共通の E:\X68_DEV\emulators\run68x は変更しません。

- 原本: E:\X68_DEV\sources\run68x-vim-reference
- 再ビルド: PATH=/mingw64/bin:/usr/bin:$PATH python3 prepare_run68.py
- 取得コミットと差分: tools/run68-source.json、tools/run68-truncate.patch
- ライセンス: tools/run68-LICENCE（GPL-2.0-or-later）

コンパイラ・Make・Python・Git・ホスト GCC は既存環境を使用します。configure、autoconf、ctags、xxd、ホスト版 Vim を新たに実行する必要はありません。これらのホスト開発ツールを X68000 上で実行する構成ではありません。

## ライセンス

Vim 本体と移植コードは Vim ライセンスに従います。VIM-LICENSE と上流 runtime/doc/uganda.txt を参照してください。
