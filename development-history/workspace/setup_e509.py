from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim')
shared=Path('E:/X68_DEV/shared')
d=shared/'JPE509'
assert not d.exists()
d.mkdir()
launch=('VIM.X -u NONE -i NONE -n -w A:\\JPE509\\KEYS.LOG --cmd '
        '"set nocompatible encoding=cp932 fileencoding=cp932 '
        'fileformat=dos showmode ruler nomore" A:\\JPE509\\OUT.TXT\r\n')
(shared/'Y.BAT').write_bytes(launch.encode('ascii'))
e=p/'tests/backup-default'
for old,new in [('bdef-names.txt','after-names.txt'),('backup_default.ex','regression.ex')]:
    shutil.copy2(p/'tests/work'/old,e/new)
shutil.copy2(p/'tests/results.json',e/'check-results.json')
wrapper='''from pathlib import Path
import sys
original=Path(__file__).resolve().parents[1]/'upstream_tests.py'
sys.path.insert(0,str(original.parent))
source=original.read_text()
needle="OUT = ROOT / 'tests/upstream-suite'"
assert source.count(needle)==1
source=source.replace(needle,"OUT = ROOT / 'tests/backup-default/upstream'")
exec(compile(source,str(original),'exec'),{'__name__':'__main__','__file__':str(original)})
'''
(e/'run_related.py').write_text(wrapper,encoding='utf-8')
print('Prepared native no-mapping/default-backup launch and related upstream run')
