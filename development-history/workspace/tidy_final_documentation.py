from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'README.md';s=p.read_text();anchor='- メモリ: 12 MB 構成を前提とします。32 KB の既定スタックを 1 MB に拡張しています。';assert anchor in s;s=s.replace(anchor,anchor+'\n- Human68k の CONFIG.SYS は `FILES=64` を推奨します。多数の変更済みバッファを扱うための設定で、変更後は再起動してください。');s=s.replace('画面は [日本語入力試験記録](tests/japanese/README.md) を参照してください。','画面は [日本語入力試験記録](tests/japanese/README.md)、修正後の同一バイナリでの再確認は [現在の記録](tests/japanese/current/README.md) を参照してください。');p.write_text(s)
p=r/'tests/japanese/README.md';s=p.read_text().replace('現在の設定は CONFIG-after.SYS として保管。','当時の設定は CONFIG-after.SYS として保管。修正後のFILES=64設定は current/CONFIG.SYS。');p.write_text(s)
p=r/'tests/japanese/current/README.md';s=p.read_text().replace('プローブのCソースは ../../handleprobe.c。','プローブのCソースは ../../handleprobe.c。再構築は `m68k-xelf-gcc -m68000 -O2 -g -Wall -Wextra -o hndprobe.x tests/handleprobe.c`。');p.write_text(s)
p=r/'tests/iteration-help-memory/INTERMEDIATE.md';p.write_text('The diagnostic filter was passed incorrectly through Bash and matched no cases. This is not validation. The corrected selection and its nine passing cases are in ../iteration-help-memory-confirmed.\n')
