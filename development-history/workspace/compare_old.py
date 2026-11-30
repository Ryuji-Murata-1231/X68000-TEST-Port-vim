from pathlib import Path
import difflib
r=Path('/e/X68_DEV/projects/vim')
for name in ['test21','test22','test27']:
 a=(r/'../../sources/vim/src/testdir'/f'{name}.ok').read_text(errors='replace')
 b=(r/'tests/iteration-cpu-only/logs'/f'{name}.actual').read_text(errors='replace') if(r/'tests/iteration-cpu-only/logs'/f'{name}.actual').exists() else ''
 print(name,''.join(difflib.unified_diff(a.splitlines(True),b.splitlines(True)))[:4000])
