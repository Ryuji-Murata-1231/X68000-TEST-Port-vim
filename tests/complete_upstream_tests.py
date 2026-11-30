"""Continue discovered tests not reached after a target Vim early exit."""
from pathlib import Path
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor, as_completed
import importlib.util
import json
import shutil
import sys

root=Path('/e/X68_DEV/projects/vim')
out=root/'tests/upstream-suite'
spec=importlib.util.spec_from_file_location('upstream_tests',root/'tests/upstream_tests.py')
h=importlib.util.module_from_spec(spec)
spec.loader.exec_module(h)
rows=json.loads((out/'attempts.json').read_text(encoding='utf-8'))
by_file=defaultdict(list)
for row in rows:
    by_file[row['file']].append(row)
jobs=[]
for file,records in by_file.items():
    known={t for r in records for e in r.get('events',[]) if e['event']=='discovered' for t in e['tests'] if t}
    begun={e['test'] for r in records for e in r.get('events',[]) if e['event']=='begin'}
    if known-begun:
        jobs.append((file,known,begun,max(r['attempt'] for r in records)))
print('Additional files:',[(j[0],len(j[1]-j[2])) for j in jobs],flush=True)

def complete(index,job):
    file,known,begun,attempt=job
    td=h.WORK/'src'/('testdir'+str(index+4))
    shutil.copytree(h.UPSTREAM/'src/testdir',td,dirs_exist_ok=True)
    h.patch_runner(td)
    skip={t.removesuffix('()') for t in begun}
    known={t.removesuffix('()') for t in known}
    records=[]
    while known-skip:
        attempt+=1
        rec=h.invoke(Path(file).stem,45,attempt,skip,td)
        records.append(rec)
        (out/f'completion-{index}.json').write_text(json.dumps(records,ensure_ascii=False,indent=2),encoding='utf-8')
        ev=rec['events']
        known.update(t.removesuffix('()') for e in ev if e['event']=='discovered' for t in e['tests'] if t)
        called={e['test'].removesuffix('()') for e in ev if e['event']=='begin'}
        if not called-skip:
            break
        skip.update(called)
    return records

shutil.copy2(out/'attempts.json',out/'make-attempts.json')
extra=[]
with ThreadPoolExecutor(max_workers=4) as pool:
    futures=[pool.submit(complete,i,j) for i,j in enumerate(jobs)]
    for future in as_completed(futures):
        extra.extend(future.result())
rows.extend(extra)
(out/'completion-attempts.json').write_text(json.dumps(extra,ensure_ascii=False,indent=2),encoding='utf-8')
(out/'attempts.json').write_text(json.dumps(rows,ensure_ascii=False,indent=2),encoding='utf-8')
manifest=json.loads((out/'manifest.json').read_text())
manifest['completion_pass']={'reason':'Continue functions not reached after early Vim exit; do not retry already called failing functions','additional_attempts':len(extra),'files':[j[0] for j in jobs]}
(out/'manifest.json').write_text(json.dumps(manifest,ensure_ascii=False,indent=2),encoding='utf-8')
sys.path.insert(0,str(root/'tests'))
from upstream_report import summarize
sys.exit(1 if summarize(rows) else 0)
