# マッピングを使わない日本語実入力・検索置換・Undo・Redo

> この文書は修正前バイナリの記録です。その後E509の原因を修正し、既定backupextのまま再試験に成功しました。[修正後の結果](../../backup-default/README.md)を参照してください。

確認日: 2026-11-30（日本時間）。XM6で本文、検索語、置換コマンド内の検索語、置換語をそれぞれ新しくASK68Kで入力した。2行の検索・一括置換、Undo、Redo、保存、再読み込みは確認できた。ただし、既定設定で最初の上書き保存がE509になったため、通常の `:set bex=.bak` による回避設定が必要だった。結果は **PASS_WITH_SETTING** とし、既定設定で全操作が成功したとは扱わない。

## 検証条件とマッピング不使用の確認

- XM6 TypeG 3.38、EXPERT、10 MHz、RAM 12 MiB、Human68k 3.02、ASK68K 3.02。WindrvXMのA:は `E:\X68_DEV\shared`。
- Vim 9.2.1428、上流コミット `afbacaf4176261df7fb95e46610b6b26d3429860`。プロジェクトと共有先のvim.xのSHA256はいずれも `c2e520f1016e1cab8ecdb00c5a7e3c19c42981e92adfd75d5e258218474d83d6`。
- 新規の `A:\JPNOMAP\OUT.TXT` をN.BATで起動。起動前に本文ファイルが存在しないことを確認した。N.BATの実物を保存している。
- `-u NONE -i NONE -n`、`--cmd`はnocompatible・文字コード・改行・表示設定のみ。`-S`、初期化スクリプト、autocmd、本文挿入スクリプト、入力キースクリプト、貼り付けは使用しない。
- 起動後、通常の `:map` と `:map!` を入力し、両方とも `No mapping found` を確認した。検証用マッピングは定義していない。
- 操作はXM6内蔵ソフトウェアキーボードを1キーずつクリック。F1でASK68Kオン／オフ、Spaceで変換、XF5で確定。日本語の入力はすべてこの経路。
- `-w A:\JPNOMAP\KEYS.LOG` はVimが受け取ったキーの**出力記録**。入力を再生する `-s` ではない。実入力中の「にほんご」「こくご」は画面に、確定後の日本語とコマンドはKEYS.LOGに残る。

![Normalマッピングなし](xm6-nomap-no-normal-mapping.jpg)
![Insert/コマンドラインのマッピングなし](xm6-nomap-no-input-command-mapping.jpg)

## 本文の実入力

空バッファで `i`、F1、`N I H O N G O`、Space、XF5と操作して「日本語」を入力。ASK68KオンのままReturnで改行し、再度 `N I H O N G O`、Space、XF5で2行目の「日本語」を入力した。F1でオフ、EscでNormalへ移り、通常の `:w` で保存。2L, 16B writtenを確認した。ホスト側は本文を作成せず、保存済みOUT.TXTをN01.TXTへ証拠コピーした。

~~~text
日本語
日本語
~~~

![2行目の読みを実入力](xm6-nomap-body-reading2.jpg)
![本文を保存](xm6-nomap-body-saved.jpg)

## 検索語・置換語も日本語で実入力

1. `/` を入力してからF1でASK68Kオン。`N I H O N G O` →「にほんご」→ Spaceで「日本語」→ XF5で確定 → F1オフ → Return。`/日本語` により2行目末尾から1行目1列へ移動した。続けて通常の `n` で2行目1列へ移動した。
2. `:%s/` を1キーずつ入力。再びASK68Kで `N I H O N G O` →「日本語」を新規入力・確定した。直前の検索の履歴やレジスタを引用していない。
3. `/` を入力し、ASK68Kで `K O K U G O` →「こくご」→ Spaceで「国語」→ XF5で確定 → F1オフ。`/g` とReturnで `:%s/日本語/国語/g` を実行した。1・2行目がともに「国語」へ置換された。

![検索の読みを実入力](xm6-nomap-search-reading.jpg)
![検索語の確定](xm6-nomap-search-command.jpg)
![検索後の1行目1列](xm6-nomap-search-first.jpg)
![nで2行目1列](xm6-nomap-search-next.jpg)
![置換コマンドの検索語も新規実入力](xm6-nomap-substitute-search-reading.jpg)
![置換語の読みを実入力](xm6-nomap-replacement-reading.jpg)
![置換語を漢字変換](xm6-nomap-replacement-conversion.jpg)
![全コマンドを入力](xm6-nomap-substitute-command.jpg)

## 上書き保存で発見した問題と回避設定

置換直後の通常の `:w` は **E509: Cannot create backup file (add ! to override)** で失敗した。OUT.TXTは元の日本語2行の16バイトのままであり、この時点のファイルをBEFORE.TXTとして保存した。BEFORE.TXTと最初のN01.TXTの完全一致を確認した。

既定のbackupextは `~`（build/src/optiondefs.h）、shortnameも既定で有効。build/src/fileio.cのbuf_modnameとbuild/src/bufwrite.cのバックアップ生成経路を確認した。Human68kの拡張子制限とバックアップ名生成の組合せが原因候補だが、失敗したDOS呼び出しと生成名を追跡した根本原因の確定までは行っていない。A:共有ドライブで観測した問題であり、全ドライブや実機でも同じと断定しない。

XM6で通常の `:set bex=.bak` を1キーずつ入力すると、続く通常の `:w` が2L, 12B writtenで成功した。`bex`は`backupext`の短縮名。この試験では `:w!`、`nobackup`、`nowritebackup` を使わず、バックアップ作成を有効にしたまま進めた。回避設定はそのセッション内だけで、実際に起動したN.BATには追加していない。

通常利用の設定ファイルには、現時点では `set backupext=.bak` を推奨する。この問題は「X68000の仕様上実装不能」として除外せず、移植側のバックアップ名生成の改善候補として残す。本体ソースの修正・再ビルドは今回行っていない。

![既定設定の上書き失敗](xm6-nomap-backup-error.jpg)
![回避設定を実入力](xm6-nomap-backup-setting.jpg)
![通常のwによる保存成功](xm6-nomap-replaced-saved.jpg)

## Undo・Redo・保存・再読み込み

回避設定後は次の操作をすべて通常のキーで実施した。各保存完了を画面で確認してから、OUT.TXTのバイト列をホスト側に証拠コピーした。ホストからVim本文や保存先ファイルへ書き込む操作はしていない。

| 証拠ファイル | 操作／状態 | 内容（各行CRLF） | バイト数 | 照合 |
|---|---|---|---:|---|
| N01.TXT | 新規入力後 `:w` | 日本語／日本語 | 16 | 期待値と一致 |
| BEFORE.TXT | E509直後のディスク内容 | 日本語／日本語 | 16 | N01と一致 |
| N02.TXT | 置換後、設定変更後 `:w` | 国語／国語 | 12 | 期待値と一致 |
| N03.TXT | `u` を1回、`:w` | 日本語／日本語 | 16 | N01と完全一致 |
| N04.TXT | Ctrl-Rを1回、`:w` | 国語／国語 | 12 | N02と完全一致 |
| N05.TXT | `:e` で再読み込み、`:w` | 国語／国語 | 12 | N02・N04と完全一致 |
| OUT.TXT | 最終保存ファイル | 国語／国語 | 12 | N05と完全一致 |

Undoは一括置換を1回で戻し、Redoは同じ変更を1回で復元した。`:e` 後は画面で「国語」2行と2L, 12Bを確認し、読み込んだバッファをさらに `:w` で保存することで、再読み込み結果も同じバイト列になることを確認した。最後に通常の `:q` でHuman68kのA:\>へ正常復帰した。

![Undo後に保存](xm6-nomap-undo-saved.jpg)
![Redo後に保存](xm6-nomap-redo-saved.jpg)
![再読み込み](xm6-nomap-reopened.jpg)
![再読み込み後の保存](xm6-nomap-reopened-saved.jpg)
![正常終了](xm6-nomap-finished.jpg)

## 証拠と機械照合

このディレクトリに、起動バッチN.BAT、KEYS.LOG、読みやすく展開したKEYS-readable.txt、各段階の保存ファイル、画面27枚、results.json、verify.pyを保存した。verify.pyは保存済み証拠の検証専用で、XM6へキーを送らず、本文ファイルを生成・編集しない。7ファイルのCP932/CRLF全バイト、実際のキー列、起動バッチ、画面数をassertする。

~~~text
python verify.py
PASS_WITH_SETTING: 7 byte comparisons; actual key sequence PASS; 27 screenshots
~~~

KEYS.LOGは96バイトで、Esc直後にVim内部の `80 FD 35`（build/src/keymap.hのKS_EXTRA=253、KE_IGNORE=53、K_IGNORE）が1個含まれる。生記録は保持し、コマンド列照合時のみその1個を除外した。KEYS-readable.txtでは `<K_IGNORE>` と表示する。期待する実コマンド列全体と一致した。

検証範囲は短いCP932の2行に対する検索・全行置換。同一パターンが異なる行にあることを確認したもので、改行そのものにマッチする複数行正規表現の試験ではない。UTF-8コンソール、他IME、実機、長文は対象外。Vimバイナリは変更せず、上流make testの再実行は今回行っていない。
