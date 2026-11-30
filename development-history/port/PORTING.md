# Human68k 移植の仕様と制約

## 構成

公式 Vim 9.2.1428 の Normal 構成をベースにしています。取得コミットは UPSTREAM.json で固定して記録します。上流の全編集コアを使用し、os_unix.c を os_x68k.c に置き換えました。共通処理のため UNIX マクロを使用しますが、実行 OS は Human68k であり POSIX 環境ではありません。

prepare.py は原本 sources/vim/src を build/src にコピーし、移植に必要な変更だけを適用します。patches/vim-x68k.patch で上流との差分を確認できます。configure をホスト環境で動かして X68000 の機能を誤判定することを避けるため、検証した Newlib の機能を config.h に列挙しています。公開済みのコマンド索引ヘッダを使用するので、索引生成のためのホスト Vim も不要です。

## 実装した OS 層

- 画面出力: Human68k DOS WRITE。専用 builtin_x68k 端末定義を使用し、xterm への問い合わせを送信しません。
- 入力: DOS KEYSNS / GETC と Vim の入力バッファ。CSI バイトをエスケープし、CP932 の入力と特殊キー表現を区別します。
- 待ち: IOCS ONTIME の 1/100 秒カウンタで入力待ちと delay を処理します。
- コンソール状態: BREAKCK と IOCTRL の状態を保存し、終了・外部コマンド時に復元します。
- ファイル: Newlib の open/read/write/stat/readdir を使用。open に明示的な O_BINARY を渡して、CR・LF・Ctrl-Z・NUL を保存します。
- 名前比較: Human68k の Newlib が st_dev / st_ino を全ファイルで 0 にするため、バッファ・パス・バックアップの同一性判定を正規化した名前で行います。
- ドライブと区切り: X:、相対パス、ルート、slash/backslash を扱い、CP932 の第 2 バイトの 0x5c を区切りに変更しません。
- 権限: 単一ユーザー OS として UID/GID=0、パスのアクセス確認と読み取り専用属性を実装します。
- メモリ: 256 KiB のスタックと下限チェックを追加。編集用の maxmem は既定 1024 KiB、maxmemtot は 4096 KiB。全バイナリや構文情報を含む総常駐量とは異なります。
- shell: DOS EXEC2 による子プログラムの同期実行。shell と shellcmdflag を利用し、255 バイトを超えるコマンドを拒否します。外部シェルの実体はゲストに必要です。

## OS 差異によって提供しない機能

| 機能 | 理由・代替 |
|---|---|
| GUI | 要求により含めません。テキストコンソール専用です。 |
| job / channel / :terminal / PTY | この Newlib 構成には fork/execve、POSIX 非同期パイプ、PTY がありません。DOS の同期 EXEC を使用します。 |
| suspend / バックグラウンド実行 | 対応する Unix ジョブ制御がありません。Ctrl-Z で停止できません。 |
| OS クリップボード、X11、Wayland、clientserver | Human68k の標準コンソールに同等の API がありません。レジスタとファイル経由を使用します。clipboard_provider の Vim script 機能表示は OS 統合を意味しません。 |
| ACL、所有者、グループ、拡張属性、ハードリンク、シンボリックリンク | Human68k の通常のファイルシステムに対応する機構がありません。読み取り専用属性を扱います。 |
| コンソールタイトル、アイコン、端末サイズの自動通知 | 標準テキスト画面に対応する通知・ウィンドウ機構がありません。:set lines=... columns=... を使用します。 |
| truecolor、xterm マウス、画像、外部 GUI 通知 | 対応する端末プロトコルや描画 API を採用しません。文字と反転・強調表示を使用します。 |

## 今回の構成で未対応・制限した機能

以下は原理的な実装不可能を断定するものではありません。

- Python/Ruby/Perl/Lua/Tcl 等の組み込みインタープリタ、gettext、cscope、プリンタ連携、ネットワーク拡張、音声は導入していません。
- 高精度タイマ・非同期シグナルタイマを追加していないため、+timers / +reltime / 正規表現の時間制限は無効です。長時間の処理は Ctrl-C で中断してください。
- Newlib の単純な mblen とロケールに依存しない CP932 の先行バイト表を追加しました。既定 encoding=cp932、regexpengine=1 です。NFA エンジンの CP932 検索で一致しないケースを確認したため、エンジン 2 を CP932 に対して保証しません。
- iconv と UTF-8→コンソール CP932 の表示変換は追加していません。CP932 日本語を使用してください。他の DBCS 文字コードの品質は検証していません。
- 標準表示サイズは 96×31 です。画面モード検出とグラフィック画面への切り替えはしません。
- hjkl など Vim 標準キーを使用できます。Human68k の標準カーソル ESC シーケンスに対応します。独自のファンクションキー文字列は :map 等で設定してください。
- :! は同期実行です。フィルタや system() はシェルとそのリダイレクトに依存します。フィルタでは shelltemp を有効にし、Unix の shell 構文は使用しないでください。
- コマンド出力の argv 直接取り込み、シェルによる複雑なワイルドカード展開は実装していません。ファイル名の * ? [] ** は Vim の内部展開を使用します。
- ランタイム中の長すぎるファイル名とパス、外部プログラムを前提にしたスクリプトは Human68k の名前制限・導入済みツールに従います。全ランタイムの全機能は検証していません。
- 通常の複数バッファ編集を検証していますが、実機での大容量ファイルやメモリ不足時の全経路は未検証です。12 MB 構成を推奨します。

## ランタイムのファイルタイプ判定

上流 runtime/autoload/dist/ft.vim の全初期化を自動読み込みすると、この環境で内部エラーや辞書読み込みエラーを再現しました。Vim9 関数の基本実行は検証済みですが、上流ランタイムの全 Vim9 スクリプトの互換性は保証しません。

runtime/filetype.vim は C/C++、アセンブリ、Make、Python、シェル、Vim、Lua、Ruby、Perl、Rust、Go、Java、JavaScript、TypeScript、HTML、CSS、XML、JSON、YAML、Markdown、TeX、INI、BAT の一般的な拡張子を legacy autocmd で判定します。make deploy-runtime は共有先の filetype.vim をこのアダプタで置換します。原本 sources/vim は変更しません。

未登録の形式は :setfiletype c のように明示し、必要な構文定義を指定してください。独自ランタイム配置では runtimepath の先頭にこのプロジェクトの runtime を入れてください。大きな構文定義や他の Vim9 ランタイムまで完全な動作を保証するものではありません。

## run68x の差異

公式 run68x の DOS WRITE は length=0 を無処理で成功させるため、Newlib open(O_TRUNC) の切り詰めが機能しません。専用ビルドでは Windows の SetEndOfFile を呼び出すよう修正しています。Vim 以外にも影響するため、共通環境のバイナリを置換せず、make run/check が tools/run68.exe を使用します。

このホストツールのソースとライセンスは sources/run68x-vim-reference と tools/run68-* に保存しています。コンパイラ等の開発ツールは Windows で実行するクロス開発構成です。X68000 で動く必要がある実行時コードはすべて MC68000 向けにコンパイルしています。

## 検証

make check で実際の vim.x を専用 run68x 上で起動し、終了コード・Vim の assert・保存バイト列を確認します。tests/results.json に実行ファイルの SHA-256 と結果を保存します。

検証対象: バージョン、LF 編集・保存、CRLF 保持、バッファ分離・分割・タブ、Undo/Redo と wundo、繰り返しバックアップ、CP932 日本語の検索置換、NUL/CR/Ctrl-Z を含むバイナリの完全保持、Normal/Insert/Ex のキースクリプト、内部 diff、相対パス正規化と rename、子プログラムの同期 EXEC、短縮上書き、Vim9 関数。

run68x の成功だけでは実機キーボード、全 IOCS 動作、実機速度を保証しません。XM6 での確認結果は tests/XM6.md に記載します。
