from pathlib import Path
import sys,json,collections
root=Path('E:/X68_DEV/projects/vim/tests')/sys.argv[1]
paths=[root/'attempts.json'] if (root/'attempts.json').exists() else list(root.glob('attempts-*.json'))
counts=collections.Counter();bad=collections.defaultdict(set);files=set()
for p in paths:
 if not p.exists():continue
 try:records=json.loads(p.read_text(encoding='utf8'))
 except Exception:continue
 for rec in records:
  files.add(rec['file']);begun=None
  for e in rec.get('events',[]):
   if e['event']=='begin':begun=e['test']
   if e['event']=='end':
    counts['FAIL' if e['errors'] else 'SKIP' if e['skipped'] else 'PASS']+=1
    if e['errors']:bad[rec['file']].add(e['test']+': '+e['errors'][0][:120])
    begun=None
   if e['event']=='discovered' and e['source_errors']:bad[rec['file']].add(str(e['source_errors'])[:150])
  if str(rec['exit_code'])!='0':bad[rec['file']].add('EXIT '+str(rec['exit_code'])+' '+str(begun))
print(root.name,'files',len(files),'cases',dict(counts))
for f,tests in sorted(bad.items()):
 print(f,len(tests))
 for t in sorted(tests):print(' ',t)
