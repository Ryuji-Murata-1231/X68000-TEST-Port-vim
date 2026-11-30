from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'PORTING.md';s=p.read_text();s=s.replace('子 Vim も毎回同じ最新ビルドへ更新します。','親子 Vim は全件実行開始時に固定した同一ビルドを使います。');s=s.replace('期待値自体の変更や失敗の無条件許可はしません。','OS依存の期待値や独立実行に必要な前提条件の変更は、根拠とともに tests/FIXES.md に明記します。失敗の無条件許可はしません。');p.write_text(s)
p=r/'tests/FIXES.md';s=p.read_text();s += '''

ハンドル設定の参照: [OS WORK MANUAL](https://github.com/kg68k/puni/blob/main/oswork.txt)
の $1c6e は最大ハンドル数を FILES 設定値+2としている。
[run68x の原本](https://github.com/kg68k/run68x/blob/fc28826dd795b1f0a3241f0b03fe2353e12e7233/src/run68.h)
にある20固定の上限とは区別する。64にした設定はOSの再起動後に有効となる。
42バッファの回帰と上流スイートはrun68xで確認し、この追加設定でのXM6ハンドル上限の実測は含めない。
''';p.write_text(s)
