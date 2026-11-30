from pathlib import Path
import sys
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'))
from platform_adapt import adapt
td=r/'build/fixture-check';td.mkdir(exist_ok=True)
adapt(td,td,(r/'../../sources/vim').resolve())
for name in ['test_backup.vim','test_mksession.vim']:
 text=(td/name).read_text()
 print(name)
 for line in text.splitlines():
  if 'x68_' in line or 'assert_match' in line and 'Xbackup' in line:print(line)
print('Fixture patch generated successfully')
