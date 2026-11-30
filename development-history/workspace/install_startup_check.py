from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim')
shutil.copy2(Path(__file__).resolve().parent/'startup_check.py',p/'tests/startup_check.py')
f=p/'tests/check.py'
s=f.read_text(encoding='utf-8')
needle="report={'passed':results"
assert s.count(needle)==1
s=s.replace(needle,"from startup_check import check_startup\ncheck_startup()\nresults.append('startup')\n\n"+needle)
f.write_text(s,encoding='utf-8')
