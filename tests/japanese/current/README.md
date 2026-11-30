# 現在のバイナリでのXM6再確認

2026-11-30、日本時間。Vim SHA256は results.json に記録。上流スイートのものと同一。
XM6 TypeG / 10 MHz / RAM 12 MiB / Human68k 3.02 / ASK68K 3.02。

CONFIG.SYS を FILES=64 として再起動した。
HNDPROBE.X は JPSTATE.LOG を42回同時に開き、最大fd=46、errno=0を記録した。
プローブのCソースは ../../handleprobe.c。再構築は `m68k-xelf-gcc -m68000 -O2 -g -Wall -Wextra -o hndprobe.x tests/handleprobe.c`。

J.BATで空のVimを起動し、F1、NIHONGO、Space、XF5、F1で「日本語」を実入力した。
日本語本文の貼り付けやスクリプト生成はしていない。
Esc、sで保存（8 byte）、0、xで「日」を削除し、pで再保存（6 byte）、rで開き直して「本語」を確認。
qで終了し、A:プロンプトへ復帰。JPSTATE.LOGのv:errmsgは空、encodingはcp932。
s/p/r/qは検証スクリプトにあるwrite/edit/qaの短縮マッピング。

| 保存ファイル | 実測CP932バイト列 |
|---|---|
| JPSAVE.TXT | 93 FA 96 7B 8C EA 0D 0A |
| JPEDIT.TXT | 96 7B 8C EA 0D 0A |

![入力と保存](xm6-japanese-saved.jpg)
![漢字1文字の削除と保存](xm6-japanese-edited.jpg)
![保存後の再読み込み](xm6-japanese-reopened.jpg)
![Human68kへ復帰](xm6-japanese-finished.jpg)
