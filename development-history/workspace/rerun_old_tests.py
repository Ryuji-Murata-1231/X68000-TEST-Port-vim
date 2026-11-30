from pathlib import Path
import importlib.util
import json
import shutil

root=Path('/e/X68_DEV/projects/vim')
out=root/'tests/upstream'
manifest=json.loads((out/'manifest.json').read_text())
names=[n for n in manifest['names'] if n[4:].isdigit()]
backup=out/'logs/initial-oldstyle'
backup.mkdir(exist_ok=True)
for name in names:
    for path in (out/'logs').glob(name+'.*'):
        if path.is_file():
            shutil.copy2(path,backup/path.name)
spec=importlib.util.spec_from_file_location('upstream_tests',root/'tests/upstream_tests.py')
module=importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
records=module.worker(99,names,45,True)
(out/'old-utf8-attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2),encoding='utf-8')
print('Old-style UTF-8/setup rerun complete')
