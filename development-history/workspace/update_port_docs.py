from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'PORTING.md';s=p.read_text()
s=s.replace('256 KiB のスタックと下限チェックを追加。','1 MiB のスタックを予約。')
s=s.replace('- 高精度タイマ・非同期シグナルタイマを追加していないため、+timers / +reltime / 正規表現の時間制限は無効です。長時間の処理は Ctrl-C で中断してください。','- +reltime / +timers は IOCS ONTIME の10 ms分解能で実装。POSIX シグナルを使わず、正規表現エンジン内のチェックポイントで期限を確認します。入力待ちでもコールバックを処理し、feedkeys による更新を上位ループへ返します。1 ms精度や非同期プリエンプションは提供しません。')
a=s.index('## ランタイムのファイルタイプ判定')
b=s.index('## run68x の差異',a)
s=s[:a]+'''## ランタイムのファイルタイプ判定

公式の filetype.vim と autoload/dist/ft.vim を使用します。以前の簡易アダプタが必要だったスクリプト解析の失敗は run68x の CMPA.W バグに起因し、修正後は正式ランタイムで C/Rust の判定と syntax 読み込みが成功しました。簡易アダプタは既定の配布・検証から除去しました。

'''+s[b:]
a=s.index('## run68x の差異');b=s.index('## 検証',a)
s=s[:a]+'''## run68x の差異

プロジェクト専用の tools/run68.exe を使用します。共通環境のエミュレータは変更しません。

- DOS WRITE(length=0) の切り詰め、DOS_FILES/NFILES の8.3欄と検索ハンドル解放を修正。
- CMPA.W はソースを符号拡張した後、32ビットの結果から CCR を計算。
- DOS EXEC の親レジスタとハンドル表を保存・復元。Windows の DuplicateHandle で子プロセスのハンドルを独立させ、共有のファイル位置と独立した close を保持。
- DOS_DUP/DUP2/CLOSE で標準ハンドルを扱い、シェルのリダイレクトを可能にした。

再現用ソース、修正内容と測定結果は [調査記録](tests/FIXES.md)、再生成処理は prepare_run68.py に保存しています。ライセンスは tools/run68-LICENCE。取得元原本 sources/run68x-vim-reference を変更しません。

Human68k の COMMAND.X は BIND コンテナです。run68x はそのままではスタブだけを実行します。テスト準備では公式 BIND.X で COMMANDO.x を build/shell へ展開し、その実体を使用します。共有フォルダの COMMAND.X は変更しません。

COMMAND.X は POSIX の括弧付き subshell や単一引用符に依存する引用を解釈しないため、フィルタと shellescape は DOS 形式で生成します。子 Vim / xxd のプログラムパスもバックスラッシュ表記を使用します。

'''+s[b:]
a=s.index('## 上流スイートによる追加検証')
s=s[:a]+'''## 上流スイートによる追加検証

`make test` は同じ上流コミットのスイートを MC68000/Newlib の vim.x で実行します。詳細な実測と全理由は [上流テスト実行記録](tests/upstream-suite/README.md)、修正前の161失敗・1未完了を含む原記録は tests/baseline-before-fixes に保存しています。

- has('unix') は偽、has('human68k') は真。共通コード用 UNIX 定義とは分離しています。
- オプション生成器もターゲット Vim で実行し、生成の成否を検査します。
- ワーカーは srcN/testdir という独立した作業ディレクトリを使い、子 Vim も毎回同じ最新ビルドへ更新します。
- 既定の無進捗制限は180秒。生成器は300秒。MC68000上で実行可能な処理を短すぎるホスト制限で除外しません。
- Human68k の既定改行はDOS形式のため、test_write_binary_file の上流 win32 条件に human68k を追加して同じ CRLF 期待値を使用します。期待値自体の変更や失敗の無条件許可はしません。差分は tests/upstream-suite/platform-tests.patch。
- Normal 構成のオプション機能や未導入の外部ツールは、OSの永久的な実装不可能とは区別します。

run68x の結果は、実機や XM6 のハードウェア確認を代替しません。
'''
p.write_text(s,encoding='utf-8')
p=r/'README.md';s=p.read_text().replace('256 KB','1 MB').replace('既定45秒','既定180秒')
s=s.replace('ファイルタイプの自動判定には Human68k 用の軽量アダプタを適用します。一般的な拡張子以外は :setfiletype で指定してください。','ファイルタイプの自動判定には公式の filetype.vim と Vim9 ランタイムを使用します。')
s=s.replace('現在の失敗を許可して成功終了する処理は入れていません。','現在の失敗を許可して成功終了する処理は入れていません。修正原因と証拠は [調査記録](tests/FIXES.md) に保存しています。')
p.write_text(s,encoding='utf-8')
p=r/'tests/FIXES.md';s=p.read_text()+'''
## シェル・ファイル・計時の追加修正

- BIND された COMMAND.X のスタブが何も実行しない問題を確認。公式 BIND.X により COMMANDO.x を展開し、ゲスト用シェルとして使用。バックスラッシュで子 Vim を起動し、feedkeys から結果ファイル保存まで成功。
- run68x の DOS_DUP(1) は -14 を返していた。標準ハンドルも複製できるよう修正し、ネストした EXEC ごとに descriptor 表を独立させた。dup_probe.c でファイル出力と標準出力復元を確認。
- system() が作る POSIX の括弧構文と単一引用符を DOS 形式へ移植。echo の出力ファイル取得に成功。
- DOS_FILES を使う Newlib stat は末尾に区切り文字のあるディレクトリで失敗するため、Vim からの stat を正規化。mkdir は成功するのに finddir / :cd が失敗する状態を再現し、修正後の成功を確認。
- Windows 版 Vim と同様、読み取り専用属性を解除してから一時ファイル・バックアップを削除。強制保存を修正。
- swap 名を短くするため shortname を既定で有効化。make check のバックアップ検査も実際に生成される back_txt.bak を検査する。
- IOCS の日数・1/100秒カウンタで gettimeofday / reltime / timers / 正規表現タイムアウトを実装。タイマが feedkeys で投入した typeahead 更新を inchar_loop に通知。上流 test_timers は28関数を完了し、上流条件による5スキップ以外に失敗なし。
- run68x の CPU 修正後、正式な filetype.vim / autoload/dist/ft.vim が動作。簡易アダプタを外し、上流ランタイムを復元。
''';p.write_text(s,encoding='utf-8')
