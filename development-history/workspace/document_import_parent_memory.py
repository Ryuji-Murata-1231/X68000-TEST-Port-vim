from pathlib import Path
r=Path('E:/X68_DEV/projects/vim');p=r/'tests/FIXES.md';p.write_text(p.read_text()+'''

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
''')
