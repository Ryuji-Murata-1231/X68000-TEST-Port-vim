from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text().replace("            for old,new in [('Test_tohtml_basic.c.html'", "            (td/'samples').mkdir(exist_ok=True)\n            for old,new in [('Test_tohtml_basic.c.html'",1);p.write_text(s)
# The runner source comment has no literal backslash before its double quote.
p=r/'tests/upstream_tests.py';s=p.read_text()
lines=s.splitlines(True)
for i,line in enumerate(lines):
 if 'modified = modified.replace' in line and 'Each selected function' in line:
  suffix=line.split(', ',1)[1]
  lines[i]="    modified = modified.replace("+repr('" Execute the tests in alphabetical order.')+', '+suffix
p.write_text(''.join(lines))
