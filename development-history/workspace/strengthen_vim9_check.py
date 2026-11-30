from pathlib import Path
r=Path('/e/X68_DEV/projects/vim');p=r/'tests/check.py';s=p.read_text()
needle="call assert_equal(42,X68Add(19,23))''')"
replacement="""call assert_equal(42,X68Add(19,23))
def g:X68Loops(): number
  var total = 0
  if total == 0
    while false
      total = 999
    endwhile
    var n = 0
    while n < 4
      total += n
      n += 1
    endwhile
    for value in [4, 5]
      total += value
    endfor
  endif
  return total
enddef
call assert_equal(15,X68Loops())''')"""
assert needle in s;s=s.replace(needle,replacement);p.write_text(s)
p=r/'tests/FIXES.md';s=p.read_text();s+='''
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
''';p.write_text(s)
p=r/'Makefile';s=p.read_text().replace('PATH=/mingw64/bin:/usr/bin:$PATH','PATH=/mingw64/bin:/usr/bin:$$PATH');p.write_text(s)
