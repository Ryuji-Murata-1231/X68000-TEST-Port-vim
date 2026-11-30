from pathlib import Path
r=Path('E:/X68_DEV/projects/vim');p=r/'tests/FIXES.md';s=p.read_text()+'''

## 複数ヘルプ location list のメモリ

バックスラッシュの修正で公式runtime全体を正しく検索するようになり、
`Test_Multi_LL_Help` は `window` で6379件、`buffer` で5302件の結果を得る。
非空の確認に `len(getloclist(n))` を使うと全要素を辞書へ複製し、12 MiBでE41となった。
検索パターン、公式ヘルプ、3ウィンドウのassertは変更せず、
`getloclist(n, {'size':1}).size != 0` で全く同じ非空条件を確認する。
複製が不要な検査なのでスキップはしない。
修正前の途中実行は iteration-help-list-copy に保存し、成功の集計には用いない。
''';p.write_text(s)
