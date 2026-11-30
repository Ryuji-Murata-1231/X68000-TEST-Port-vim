from pathlib import Path
import sys
original=Path(__file__).resolve().parents[1]/'upstream_tests.py'
sys.path.insert(0,str(original.parent))
source=original.read_text()
needle="OUT = ROOT / 'tests/upstream-suite'"
assert source.count(needle)==1
source=source.replace(needle,"OUT = ROOT / 'tests/backup-default/upstream'")
exec(compile(source,str(original),'exec'),{'__name__':'__main__','__file__':str(original)})
