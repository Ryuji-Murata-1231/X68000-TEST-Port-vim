from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/prepare_run68.py')
s=p.read_text()
needle='# Reuse the official CMake source list'
patch='''# CMPA always compares 32 bits, after sign-extending a word source.
cpu=dst/'src/line_b.c'
cpu_text=cpu.read_text(encoding='utf-8')
a=cpu_text.index('static bool Cmpa(')
b=cpu_text.index('static bool Cmpm(',a)
part=cpu_text[a:b]
assert 'cmp_conditions(src_data, old, ans, size);' in part
part=part.replace('cmp_conditions(src_data, old, ans, size);','cmp_conditions(src_data, old, ans, S_LONG);')
cpu.write_text(cpu_text[:a]+part+cpu_text[b:],encoding='utf-8')
'''
assert needle in s
s=s.replace(needle,patch+needle)
p.write_text(s)
