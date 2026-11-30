import json
from pathlib import Path
from collections import defaultdict,Counter
r=Path('E:/X68_DEV/projects/vim/tests/upstream-suite')
bad=defaultdict(list);counts=Counter();files=set()
for f in r.glob('attempts-*.json'):
 try:records=json.loads(f.read_text())
 except json.JSONDecodeError:continue
 for rec in records:
  name=rec['file'];files.add(name)
  if rec.get('old_style'):
   counts['PASS' if rec['passed'] else 'FAIL']+=1
   if not rec['passed']:bad[name].append('old-style '+str(rec['exit_code']))
  for e in rec.get('events',[]):
   if e['event']=='end':
    counts['FAIL' if e['errors'] else 'SKIP' if e['skipped'] else 'PASS']+=1
    if e['errors']:bad[name].append(e['test']+': '+'; '.join(e['errors']))
   if e['event']=='discovered' and e['source_errors']:bad[name]+=e['source_errors']
  if rec['exit_code']!='0' and rec['exit_code']!=0:bad[name].append('exit '+str(rec['exit_code']))
  if not rec.get('old_style') and not any(e['event']=='finish' for e in rec.get('events',[])):bad[name].append('incomplete')
for name,errors in sorted(bad.items()):print(name,len(errors),errors[0][:300])
print('files',len(files),'cases',dict(counts))
(r/'current-unresolved.json').write_text(json.dumps(bad,ensure_ascii=False,indent=2),encoding='utf8')
