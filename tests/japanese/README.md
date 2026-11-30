# XM6 での日本語入力・編集・保存確認

確認日: 2026-11-30（日本時間）。結果: 以下の短い CP932 テキストについて、かな漢字変換による実入力、漢字1文字の削除、保存、再読み込みに成功しました。Vim 本体の変更・再ビルドは不要でした。

## 確認条件

- XM6 TypeG 3.38 / EXPERT / 10 MHz / RAM 12 MB / Human68k 3.02。
- WindrvXM の A: は E:\X68_DEV\shared。プロジェクトと共有先の vim.x は同一バイナリ。
- Vim 9.2.1428、encoding=cp932、fileformat=dos。
- 既存の ASK68K.SYS 3.02 と、SX-WINDOW 配布物の X68K.DIC を使用。
- XM6 内蔵ソフトウェアキーボードをクリックして入力。日本語本文の貼り付け、キースクリプト、日本語を挿入する Vim script は使用していません。

## 日本語入力の確認

1. Human68k から J.BAT で Vim を起動。JPNTEST.EX が空バッファを Insert モードにします。
2. F1 で ASK68K を有効にし、N I H O N G O を入力。「にほんご」を確認。
3. Space で「日本語」に変換し、XF5 で確定。F1 で ASK68K を無効にします。
4. Vim の先頭行に「日本語」が表示されることを確認。Esc で Normal モードへ移ります。
5. :write! A:\JPSAVE.TXT を実行。1 line, 8 bytes written を確認。

![日本語入力・保存](xm6-japanese-saved.jpg)

## 日本語編集・再保存・再読み込みの確認

1. Normal モードで 0、x を入力。「日」の2バイト全体が1文字として削除され、「本語」になります。
2. :write! A:\JPEDIT.TXT を実行。1 line, 6 bytes written を確認。
3. :edit! A:\JPEDIT.TXT でファイルを開き直し、「本語」が正しく表示されることを確認。
4. :qa! で終了し、Human68k の A:\> に復帰。VimLeavePre で記録した v:errmsg は空、encoding は cp932 でした。

![保存後の再読み込み](xm6-japanese-reopened.jpg)

ホスト側で保存バイト列も照合しました。どちらも CP932 と CRLF の期待値に完全一致しました。

| ファイル | 内容（末尾 CRLF） | 実測バイト列 |
|---|---|---|
| JPSAVE.TXT | 日本語 | 93 FA 96 7B 8C EA 0D 0A |
| JPEDIT.TXT | 本語 | 96 7B 8C EA 0D 0A |

生の保存ファイル、JPSTATE.LOG、ハッシュを含む results.json、画面3枚をこのディレクトリに保存しています。

## 日本語入力環境の追加

起動時の CONFIG.SYS には ASK68K の記述がありませんでした。既存の SYS\ASK68K.SYS を利用し、次の行を追加して XM6 をリセットしました。

~~~text
DEVICE = A:\SYS\ASK68K.SYS /DA:\DIC\X68K.DIC /EA:\ASK\VIMJPN.ASK
~~~

- 元の CONFIG.SYS は CONFIG-before.SYS、当時の設定は CONFIG-after.SYS として保管。修正後のFILES=64設定は current/CONFIG.SYS。
- ASK\ENV1.ASK を複製した ASK\VIMJPN.ASK を使用。変更は BEGIN=F1 / END=F1 の2項目のみです。
- F1: 日本語入力オン／オフ、Space: 変換、XF5: 確定。ローマ字入力です。Vim の操作キーを使う前に F1 で日本語入力をオフにします。
- この設定では F1 は ASK68K が使います。Vim のヘルプは :help で開けます。
- 辞書は [レトロPC財団のシャープ配布ページ](http://retropc.net/x68000/software/sharp/sxwindow/) の [SXWIN315.LZH](http://retropc.net/x68000/software/sharp/sxwindow/SXWIN315.LZH) から取得。取得元と SHA256 は dictionary-source.json に記録。展開した許諾条件.txt と辞書は共有先 DIC に保存しました。

日本語入力環境は確認後も有効のままです。通常は A: で VIM -u NONE -i NONE -n TEST.TXT を起動し、i、F1、ローマ字、Space、XF5、F1、Esc、:w の順に操作できます。

## 検証用マッピングについて

JPNTEST.EX は保存・再読み込みコマンドの入力を短縮するため、s / p / r / q にそれぞれ :write! / :write! / :edit! / :qa! を割り当てています。日本語本文を生成する処理はありません。

実際の試験では -u NONE の compatible モードのため、マッピング末尾の <CR> が4文字のまま入力されました。各回 Backspace を4回押してその文字列を除き、Return で上記コマンドを実行しました。これは検証スクリプトの設定不足です。実際に使った JPNTEST.EX を保持し、再現を簡単にする JPNTEST-replay.EX には先頭に set nocompatible を追加しています。再試験時はこれを共有先 JPNTEST.EX にコピーして J.BAT を実行してください。通常起動にはこれらのマッピングはありません。

この確認は上記の短いテキストと ASK68K の構成について行いました。UTF-8 表示、多様な日本語 IME、長文変換、実機での検証は含みません。


## 修正後バイナリでの再確認

上記の初回記録は保存したまま、UTF-8リテラル等の修正後の同一ビルドでも日本語の実入力・編集・保存・再読み込み・正常終了を再確認した。FILES=64で42個の同時openも実測した。[現在の記録](current/README.md) と [ハッシュ](current/results.json) を参照。


## 複数行の日本語編集の追加確認

2026-11-30、同一バイナリをXM6で使用し、日本語4行（CP932/CRLF）でカーソル移動、全角1文字・行の削除、検索置換、Undo/Redo、保存、再読み込みに成功しました。全17段階のバッファとカーソル位置等を照合し、Undo後は元の81バイト、最終保存・再読み込み後は期待する77バイトに完全一致しました。[操作・画面・証跡](multiline/README.md) と [機械照合結果](multiline/results.json) を参照してください。

## 空バッファからの日本語複数行実入力

2026-11-30、XM6のソフトウェアキーボードとASK68Kで「日本語」「漢字」「かな」を空のVimバッファへ実入力しました。ASK68Kをオンにしたまま2回のReturnで改行し、NormalモードのgJで行結合、0xで文字編集、保存、再読み込みまで成功しました。全6段階の本文・設定・位置・エラー等を照合し、保存と再読み込み後はCP932/CRLFの期待値16バイトに完全一致しました。[操作手順と画面](live-input/README.md) と [照合結果](live-input/results.json) を参照してください。

## 実入力した日本語での検索置換・Undo・Redo

2026-11-30、XM6の空バッファからASK68Kで「日本語」「日本語」「かな」の3行を新しく実入力し、1・2行目の検索、一括置換、1回のUndoによる元の22バイトへの完全復元、1回のRedoによる置換後18バイトへの完全復元、保存、再読み込み、正常終了に成功しました。全9段階の本文とメタデータを照合しました。[操作手順・画面17枚・生データ](live-replace/README.md) と [照合結果](live-replace/results.json) を参照してください。

## マッピングなし・検索語と置換語も日本語実入力

2026-11-30、検証用マッピングも初期化スクリプトも使わず、空バッファへの日本語2行、検索語「日本語」、置換コマンド内の検索語と置換語「国語」を、それぞれXM6のASK68Kで新規実入力しました。検索・全行置換・Undo・Redo・保存・再読み込み後の全バイト一致を確認しました。ただし、既定設定の最初の上書き保存はE509となり、`:set bex=.bak` による回避設定が必要でした。結果はPASS_WITH_SETTINGです。通常の `:w` を使用し、強制保存はしていません。[手順・問題と回避設定・キー記録・画面27枚](no-mapping/README.md) を参照してください。

## 既定backupextのE509修正後の再確認

2026-11-30、バックアップ名の拡張子切り詰めを修正し、既定の `backupext=~` のまま新規起動しました。本文2行・検索語・置換語をASK68Kで新規実入力し、検索、全行置換、Undo、Redo、通常の `:w`、再読み込み、再保存、正常終了に成功しました。E509・強制保存・回避設定・マッピングはなく、6保存ファイルと実キー列を完全照合しました。[原因・修正・画面22枚・生データ](../backup-default/README.md) を参照してください。前節のPASS_WITH_SETTINGは修正前の記録です。
