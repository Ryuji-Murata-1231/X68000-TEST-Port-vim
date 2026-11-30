# 上流テスト失敗の調査・修正記録

対象は Vim 9.2.1428 / afbacaf4176261df7fb95e46610b6b26d3429860。
修正前の 161 FAIL / 1 INCOMPLETE を含む結果とバイナリは
`baseline-before-fixes/` に保存した。OS 制約でない失敗を除外に読み替えない。

## 共通原因の修正

| 原因 | 修正・検証 |
|---|---|
| run68x の CMPA.W が CCR を16ビット演算として計算 | MC68000 の CMPA はワードのソースを符号拡張して32ビットで比較する。ポインタの下位16ビットが0などの場合に誤った Z/N/V/C を生成し、正しい `let` / `endif` を未認識として扱っていた。`prepare_run68.py` で S_LONG を指定。`cmpa_probe.c` の50条件は修正前37失敗、修正後0失敗。`../logs/cmpa-before.log` / `cmpa-after.log` を保存。|
| DOS_FILES/NFILES の8.3拡張子欄が未初期化 | Newlib stat がこの欄から .x/.z の実行権を判定するため executable() が常に偽になっていた。空白詰めの8.3欄と packed name の両方を設定し、検索ハンドルを解放。専用プローブで .x の拡張子78,20,20と実行権を確認。|
| EXEC の親レジスタ未復元 | 子プログラム呼出し・終了の際に親の D1-D7/A0-A6 を保存・復元。D0 は終了コードを維持。明示した D2/A2 の値が子 xxd 起動後に保たれることを確認。mode 2 の引数なしの場合のコマンドテールも初期化し、実行ファイル不在時は負のエラーを返す。|
| エンディアン設定の欠落 | MC68000 用 WORDS_BIGENDIAN を定義。|
| Human68k を Unix と広告 | 共通コード用 UNIX 定義と `has('unix')` を分離し、後者は偽に変更。`has('human68k')` を追加。Unix 専用の上流テストは上流の条件判定でスキップする。|
| 深い再帰に256 KiBのスタックでは不足 | Newlib のスタック予約を1 MiBに拡張。MC68000 の12 MB構成を想定。|
| テスト起動環境 | 全件実行開始時のバイナリを固定し、子 Vim にも同じものを配置。ワーカーディレクトリ名を `srcN/testdir` に変更し、上流が仮定する `testdir` 名を保持。各ファイルの実行前に、検証済み作業ディレクトリ内の生成 X* だけを削除し、上流の固定 X* フィクスチャを復元。生成器の制限時間を300秒に延長。|

## 再確認

通常の -O2 ビルドに戻し、調査用 fprintf は除去した。
オプション生成器は X68000 用 Vim 上で正常終了し、479778 byte の opt_test.vim を生成した。
`make check` は16項目すべて成功（`../logs/check-after-foundations.log`）。
上流全件の最終結果と実行不能理由は `upstream-suite/` に保存する。

## シェル・ファイル・計時の追加修正

- BIND された COMMAND.X のスタブが何も実行しない問題を確認。公式 BIND.X により COMMANDO.x を展開し、ゲスト用シェルとして使用。バックスラッシュで子 Vim を起動し、feedkeys から結果ファイル保存まで成功。
- run68x の DOS_DUP(1) は -14 を返していた。標準ハンドルも複製できるよう修正し、ネストした EXEC ごとに descriptor 表を独立させた。dup_probe.c でファイル出力と標準出力復元を確認。
- system() が作る POSIX の括弧構文と単一引用符を DOS 形式へ移植。echo の出力ファイル取得に成功。
- DOS_FILES を使う Newlib stat は末尾に区切り文字のあるディレクトリで失敗するため、Vim からの stat を正規化。mkdir は成功するのに finddir / :cd が失敗する状態を再現し、修正後の成功を確認。
- Windows 版 Vim と同様、読み取り専用属性を解除してから一時ファイル・バックアップを削除。強制保存を修正。
- swap 名を短くするため shortname を既定で有効化。make check のバックアップ検査も実際に生成される back_txt.bak を検査する。
- IOCS の日数・1/100秒カウンタで gettimeofday / reltime / timers / 正規表現タイムアウトを実装。タイマが feedkeys で投入した typeahead 更新を inchar_loop に通知。上流 test_timers は28関数を完了し、上流条件による5スキップ以外に失敗なし。
- run68x の CPU 修正後、正式な filetype.vim / autoload/dist/ft.vim が動作。簡易アダプタを外し、上流ランタイムを復元。

## 符号・文字コード・常駐量の追加調査

- GNU libiconv 1.19.1 をターゲット用に構築し、blob の UTF-16/UTF-32、readfile/writefile の変換を実装。取得アーカイブの SHA-256 は LIBICONV.json に記録。元ソースは変更しません。
- soft-float の負のゼロは独立した numeric_probe.c でも再現。-1.0/INFINITY が +0.0 になり、sin/tan 自体と printf は -0.0 を保持していました。除算の符号を境界で修正した後、test_float_func の28関数はすべて成功。
- UTF-8 で公式 filetype を有効にすると、大量の NFA プログラムの保持で12 MBを使い切りました。同じ Test_al_file は BT で成功。常駐する自動コマンド・構文強調パターンの自動選択にだけ BT を使い、通常検索は上流の自動選択を保持します。
- swap の列挙自体は正常で、以前疑った回復用パターンの製品修正は行っていません。作業パス変更による相対 swap 保存先の不在と、診断用の残存 swap を分離しました。作業ディレクトリを新規作成し、外部の絶対 swap 保存先を指定すると test_autochdir の5関数と test_buffer の29関数は失敗なしで完了。
- fixtures は Latin-1 の可逆なバイト列として処理し、上流の意図的 CP1251 データを壊しません。旧形式 .in の LF→CRLF は上流 Windows Makefile の事前処理に合わせます。結果の生バイトも保存します。
- OS のファイル名・権限・DOS シェルに合わせる変更は platform-tests.patch に全件保存します。単なる長い作業用名は短縮し、テストの目的そのものが表現不能な名前、Unix inode、12 MB超のデータを必要とするときだけ関数名と理由を残して除外します。

## Vim9 ループの m68k 構造体配置差（停止の共通原因）

`jump_T` は enum と int、`whileloop_T` / `forloop_T` は short と int を持つ。
通常の4バイト境界では後半の int が同じ位置に並ぶが、m68k は2バイト境界なので
`jump_where` は offset 4、`while_end` / `for_end` は offset 2 になる。
上流 `compile_fill_jump_to_end()` は命令種類にかかわらず union の
`jump.jump_where` へ書き込み、WHILE の本来の終了先は0のままだった。

生成命令 `WHILE $6 -> 0`、`WHILE $7 -> 0` を確認。偽の while 条件でも
関数先頭へ戻り、ファイル種別判定などの比較を繰り返していた。
正規表現86本の単体実行、キャッシュ無効版、主要モジュールの -O0 版、
入力ポーリング無効版では原因を解消できず、これらの診断用変更は製品に採用していない。

命令種類を見て `whileloop.while_end` / `forloop.for_end` / `jump.jump_where` を
それぞれ更新するよう prepare.py で修正した。元の上流ソースは変更しない。
停止していた最小内容判定は修正後に正常終了。
make check の Vim9 項目にも、if 内での0回・複数回 while と for を追加した。

## 自動ファイル名とテスト用パス

フルパスを含む swap / backup (directory / backupdir の末尾 //) と view の名前は、
区切りを / にそろえ大文字小文字を正規化したパスの SHA-256 先頭64 bitを h に続ける。
18+3文字へ収め、通常の8.3短縮ではハッシュを切らない。回復・loadview も同じ名前を再計算する。
上流のバックアップ2関数と view の検証は、生成名を同じ規則で計算し、内容・カーソル・fold の assert を保持した。
16項目の make check に複数パスの swap 分離を含める。

実際のテストツリーはプロジェクト内 t に保持し、空いているドライブだけを一時 SUBST して、
Human68k の64バイトのディレクトリ予算をテストランナー自身が消費しないようにした。
既存ドライブは置き換えず、終了時には対象の一致を再確認して自分が作った割当だけを解除する。
セッションの長い作業名は global と option の組合せを保った短い一意名へ置換した。
ファイル種別判定の数千の反復には進捗イベントを付け、assert と入力名を一切変えない。

## 機能判定・OS 境界・上流初期化の修正

- human68k の登録先が組み込み関数表になっていたため、正しい has() の機能表へ移動し、make check で human68k=1 / unix=0 / fork=0 / filterpipe=0 を検査する。同期 EXEC と一時ファイルのフィルタは実装済み。
- COMMAND.X と DOS EXEC が検索する小文字 path を、現在の Vim の PATH と一致させて渡す。native 起動時には既存 path を PATH へ取り込む。
- system()/systemlist() は一時入出力ファイル名を OS バックエンドへ渡す。DOS_DUP/DUP2 で stdin と stdout/stderr をつなぎ、EXEC 後に必ず復元する。COMMAND.X にない 2>&1 構文を必要としない。小さな C 子プログラムの OUT と ERR、および子 Vim の rand() の出力を捕捉した。
- Newlib の sbrk は拡張方向のみ DOS_SETBLOCK を変更していた。負の増分でも末尾を縮小し、malloc_trim(0) で未使用のヒープを返してから子を起動する。親子 Vim の filetype 読み込みでのメモリ不足を解消。
- Newlib getpid は未実装だった。PSP をプロセス識別子にし、親ブロックをたどって同期親子の生存を調べる。OS 管理領域は IOCS B_LPEEK で読み、無効なチェーンを検査して停止する。
- run68x IOCTRL はハンドル番号だけで CON を返していた。ゲスト CON の属性を OPEN/DUP/EXEC と区別して保持し、リダイレクトしたディスク・NUL を報告する。ホストの NUL をゲスト起動時の CON として使う headless 実行も保持する。
- run68x NAMESTS は指定ドライブも最後に A: で上書きし、カレントドライブには変数の隠蔽があった。両方を修正し、18文字の basename も展開する。ドライブ付き xxd / Vim 呼び出しの失敗は OS の制限に読み替えない。
- /path は Human68k では現在ドライブを補う必要があるため、完全名の判定は drive:/path とする。リンクのない OS に合わせて . / .. を正規化し、同一ファイルの ./ 表記を rename 前に検出して元ファイルを削除しない。
- 巨大画面の確保失敗で TabPageIdxs が NULL になった後の参照を保護。10000列・UTF-8・合成文字6面は画面配列だけで12 MiBを超えるため、元ケースは理由付きで分離し、512列の同じオプション検査も追加する。
- 上流 no_viminfo() は -i NONE の場合に明示的な wviminfo も抑止する。上流用初期化で viminfofile を戻し、対象ディレクトリ内のテスト用保存を有効化する。
- quickfix / listdict は関数ごとに新しいターゲットプロセスで起動し、無関係な Test_ 関数定義を削除して親子の常駐量を減らす。assert と入力は保持し、全関数の開始・完了を集計する。
- 上流の45秒タイマーは MC68000向けに600秒へ変更。filetype の大量判定は進捗イベントごとに監視し、内部タイマーは3600秒。未完了や時間超過は引き続き失敗であり、成功へ置換しない。
- ランタイム GetLatest のデータ名は GetLatestVimScr.dat、TOhtml の出力は .htm を使う。prepare_runtime.py と patches/runtime-x68k.patch に再生成手順と差分を保存。


## 再実行で判明した入力・計時・メモリの修正

- `ui.c` の `inchar_loop()` は有限待ち時間から経過時間を引く。IOCS の10 ms単位の時計では、最初のコールバックの前に残りが負になり、0 ms のポーリングまで無期限待ちになっていた。有限待ちの残りは0へ丸める。実行中ゲストのスタックと73634行で止まった辞書バッファを読み取って特定し、修正後は `Test_spelldump` が完了した。`make check` に2000回の `getchar(0)` を追加し、現在は17項目。
- 自動 NFA は見積もりだけで5 MiB以上を確保していた。最初の作業領域を必要に応じて増やし、巨大な自動選択パターンは既存のBTフォールバックへ戻す。明示したNFAエンジンの要求を成功へ偽装しない。
- `system()` の入力を省略した場合は子へNULを接続する。明示入力や対話的シェルのCONは別に扱う。フィルタも同じDOSハンドルの入出力・標準エラー捕捉を使用する。
- COMMAND.X のパイプ子終了時に run68x の ALLCLOSE が標準ハンドルまで閉じていた。ALLCLOSE は5以上、EXEC終了時にその子の0〜4の複製も解放し、親の表を復元する。`printf | xxd` の実出力を確認した。
- DOS_CHGDRV の成功値を選択ドライブ番号から使用可能ドライブ数へ修正した。Newlib の chdir が成功を誤認していたためで、OSの制約ではない。
- 初期環境はホストのPopen環境変数ではなく run68x のINIから設定する。実行ごとにエミュレータを複製し、VIMRUNTIME/VIM/HOME/TEMPを開始前に渡す。オプションの既定値も正しく展開される。
- オプションテスト生成物の読書きをバイト列にし、spelllangエラー値内の意図的なCRをLFへ変換しない。

## UTF-8リテラル・作業ディレクトリ・検索パターン

- elf2x68k GCCの既定実行文字集合では、`drawline.c` のUTF-8省略記号がCP932の81 63にコンパイルされていた。逆アセンブルの即値81/63でも確認した。Vim本体はUTF-8を仮定する。通常の `-fexec-charset=UTF-8` より後へ elf2x68k の既定 specs が CP932 を追加するため、専用 `vim-utf8.specs` の cc1_options で最後に UTF-8 を指定し、全オブジェクトを再構築する。新しい逆アセンブルでは E2 80 A6 を確認した。Makefileの変更も再構築依存へ含めた。実行時の既定encodingは引き続きcp932。
- Human68kの同期EXECは作業ディレクトリをOS内で共有する。子の `:cd Xrcdir` の後、親の相対ファイルが別の場所を参照していた。シェル呼出しの前に保存し、EXEC後に復元する。小さなC子がchdirした後も親のgetcwdと相対ファイルが保たれる回帰チェックを追加した。
- `mch_expandpath()` が全バックスラッシュを区切りへ変換し、ヘルプ検索の `*.\(txt\|??x\)` のエスケープまで壊していた。パス区切りとして使われるものだけ変換し、複数バイト文字も飛び越す。
- 上流テストの論理画面を80列24行に固定する。実機用の96列31行という既定値を暗黙にテストへ持ち込まない。製品の既定画面は変更しない。

## 候補検索と12 MiBでの同等検証

スペル候補の内容を検証するケースには `timeout:0` を検索方式より前へ指定する。
既定の5秒で探索が打ち切られると、正しい候補順を検証できず `Vim:Interrupt` も発生する。
時間制限オプションそのものを検証する `Test_spellsuggest_timeout` は元のまま実行する。
F2の固定端末コードを前提とする1ケースは、同じ特殊キーのInsertマッピングをUpで実行する。

補完タイムアウトの元ケースは20万個の長い文字列の文字データだけで12 MiBを超える。
元ケースにはこの理由を記録し、6000行と12000行で、短い制限での中断、長い制限で2000候補超、
自動補完での中断という同じ検証を追加する。前段で得た候補リストは後段のデータ生成前に解放する。
大きな補完・自動コマンド等のファイルは関数ごとに新しいプロセスで実行し、途中終了したケースも
失敗・未完了として記録する。上流assertの期待値を得られた値へ置き換えない。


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


ハンドル設定の参照: [OS WORK MANUAL](https://github.com/kg68k/puni/blob/main/oswork.txt)
の $1c6e は最大ハンドル数を FILES 設定値+2としている。
[run68x の原本](https://github.com/kg68k/run68x/blob/fc28826dd795b1f0a3241f0b03fe2353e12e7233/src/run68.h)
にある20固定の上限とは区別する。64にした設定はOSの再起動後に有効となる。
42バッファの回帰と上流スイートはrun68xで確認。さらにXM6を再起動し、Human68k本体で42個のファイルを同時に開けること、最大fd=46を実測した。japanese/current/HANDLES.LOG と tests/handleprobe.c を参照。


## 複数ヘルプ location list のメモリ

バックスラッシュの修正で公式runtime全体を正しく検索するようになり、
`Test_Multi_LL_Help` は `window` で6379件、`buffer` で5302件の結果を得る。
非空の確認に `len(getloclist(n))` を使うと全要素を辞書へ複製し、12 MiBでE41となった。
検索パターン、公式ヘルプ、3ウィンドウのassertは変更せず、
`getloclist(n, {'size':1}).size != 0` で全く同じ非空条件を確認する。
複製が不要な検査なのでスキップはしない。
修正前の途中実行は iteration-help-list-copy に保存し、成功の集計には用いない。


## 基準結果の集計不整合

修正前の `test21.in` はFAIL表示だが、保存された `.actual` と上流 `.ok` の
SHA256はいずれも `f42a88ade7906e5298ed6ec0d06fc0d39ad810e81fc088f4582f897eb4257e3c`、
終了コードは0、元の `passed_raw_bytes` もtrueである。
このファイルはVimの不具合として数え直さず、集計の不整合として記録する。
基準のJSONと実出力は変更せず保持し、新しい実行で出力を保存・ハッシュ照合して判定する。
全件レポートはプロセスの終了コード0だけでなく、開始した関数の完了、assert、
旧形式の実出力を検査する。異常終了や時間切れを成功へ置き換えない。


## 元の1未完了: test_options_all.vim

元のINCOMPLETEは `test_options_all.vim`。生成器 util/gen_opt_test.vim の507行目の
正しい `endif` がE492となり、exit=0でもopt_test.vimが生成されていなかった。
run68xのCMPA.W修正後は同じ生成器が正常終了し、生成物を使った実テストを実行する。
今回もmanifest.jsonのoption_generationでexit_code=0 / generated=trueを確認する。
「生成ファイルがない」という上流SKIPだけでは成功にせず、生成器の失敗は全件の失敗とする。
途中で別に現れた `test_expand_dllpath.vim` の0関数は、無効な*dllオプションのため
上流が関数を生成しない条件であり、理由を記録する。元の1未完了とは区別する。


## Vim9 importの子プロセス用連続メモリ

`Test_vim9_autoload_error` は単独では成功し、92ケースの通し実行では子の終了値1536、
Xdidit未作成で失敗した。Cプローブ resourceprobe.c でDOSの最大連続空き領域と
空きハンドル数を同じ呼出し位置から測定した。

| 親の状態 | 最大連続空き領域（_MALLOC失敗値の下位24 bit） | 空きハンドル |
|---|---:|---:|
| import試験を続けた後 | 0x365370 = 3,560,304 byte | 53 |
| 当該ケースだけを実行 | 0x66d360 = 6,738,784 byte | 53 |

シェル、引数、作業ディレクトリは同一。約3.56 MBでは子Vimとスタックを確保できない。
先行ケースが保持するimport情報等を、単一アドレス空間の親から子へ持ち越す必要はないため、
通常91ケースは元の順序で実行し、この1ケースを別の親Vimから実行する。
子の入力Xscript、crash#func、例外処理、Xdiditの期待値は変更しない。
診断は iteration-import-child-v5 と logs/import-child-diagnosis-v5.log、
修正後の92ケースは iteration-import-partition に保存した。


## 最終確認

`make test` 終了コード0。323ファイル、{'PASS': 262, 'SKIP': 61}、ケース{'PASS': 6613, 'SKIP': 1134}。
元の162ファイルの現在の判定は {'PASS': 157, 'SKIP': 5}。
`make check` 18項目成功。XM6で日本語の実入力・編集・保存・再読み込み・正常終了を再確認。
バイナリSHA256: `c2e520f1016e1cab8ecdb00c5a7e3c19c42981e92adfd75d5e258218474d83d6`。詳細は upstream-suite/README.md、
regression-audit.csv、regression-case-audit.csv、japanese/current/README.md。


## 元の162ファイルのうちファイル単位でSKIPとなった5件

| ファイル | 今回実行しない条件・理由 |
|---|---|
| test_signals.vim | UnixのkillとPOSIXシグナル、SIGWINCH等を要求する。標準Human68k/Newlibには同じAPIがない。 |
| test_termcodes.vim | 上流がUnix端末を要求し、xtermのマウス・端末応答・tput・PTYによる画面検査を含む。Human68kのIOCS端末とは仕様が異なる。 |
| test_selectmode.vim | 上流ファイル全体にCheckUnixがあり、xterm2/SGR等の端末マウス入力を含むため、その条件でSKIP。Selectモードの編集機能自体が未実装という意味ではない。 |
| test_xdg.vim | UnixのXDG設定・runtime探索規則、GUI起動を前提とする。Human68k版は文書化したHOME/_vimrcと明示VIMRUNTIMEを使う。 |
| test_plugin_glvs.vim | 全ケースがGetLatestVimScriptsのHTTPダウンロード・自動導入を検査する。現行Newlib構成にはTCP/socketとネイティブHTTPクライアントがない。PowerShell構成も存在しない。 |

GLVSでは圧縮展開コマンドの未導入判定が先に働くケースもある。
それらの生のSKIP理由もcases.csvに保存した。gzip/bzip2/xzの展開処理そのものを
X68000で実装不可能とは判定していない。それだけを追加しても、HTTPを前提とする
この一連の試験は実行できない。上流のプラットフォーム条件、未導入ツール、
OSに対応APIがない事項を混同しない。

## 既定backupextのE509修正（追加）

絶対パスのbuf_modnameがbasename長からパス全体基準のドット位置を引き、拡張子を切り詰めず `OUT.TXT~` を生成していました。`ptrlen - (e - retval)` を `ptrlen - (e - ptr)` に修正し、Human68kで扱える `OUT.TX~` を生成します。既定backupextは変更していません。prepare.pyと生成差分へ反映し再ビルド・deploy済みです。修正前はbackupcopy 3モードで不正名を再現、修正後は12組合せの回帰検証を含むmake check 19項目と関連上流5ファイルが成功しました。XM6でも回避設定・マッピングなしで日本語本文と検索・置換語を実入力し、通常保存、Undo/Redo、再読み込みまで成功しました。[原因・証拠・検証範囲](backup-default/README.md) を参照してください。

## 通常起動のE1187修正

VIM/VIMRUNTIME未設定時に実行ファイルの隣のランタイムを探索する早期初期化を追加し、make deployでランタイムも一緒に配置するようにしました。明示した環境変数は維持します。通常起動の6条件を含むmake check 20項目が成功しました。バックアップ修正後の既定設定による保存の回帰試験も通っています。[原因・修正・生データ・画面](startup-defaults/README.md)を参照してください。
