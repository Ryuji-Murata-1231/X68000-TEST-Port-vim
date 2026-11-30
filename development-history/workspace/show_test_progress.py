import json,sys
from pathlib import Path
from collections import Counter
r=Path('E:/X68_DEV/projects/vim')
for folder in sys.argv[1:] or ['upstream-suite','iteration-fixed']:
 p=r/'tests'/folder
 print('\n'+folder)
 records=[]
 paths=sorted(p.glob('attempts-*.json')) if folder=='upstream-suite' else [p/'attempts.json']
 for file in paths:
  if file.exists():
   try:records+=json.loads(file.read_text())
   except json.JSONDecodeError:pass
 seen=set();counts=Counter()
 for rec in records:
  seen.add(rec['file'])
  if rec.get('old_style'):
   counts['PASS' if rec['passed'] else 'FAIL']+=1
   if not rec['passed']: print(rec['file'],'old-style',rec['exit_code'])
  for ev in rec.get('events',[]):
   if ev['event']=='end':
    counts['FAIL' if ev['errors'] else 'SKIP' if ev['skipped'] else 'PASS']+=1
    if ev['errors']: print(rec['file'],ev['test'],json.dumps(ev['errors'],ensure_ascii=False))
  if rec['exit_code'] not in [0]:print(rec['file'],'exit',rec['exit_code'])
 print('files',len(seen),'cases',dict(counts))
 for td in sorted((r/'t').glob('src*/testdir')):
  if folder=='upstream-suite' and td.parent.name not in ['src0','src1','src2','src3']:continue
  if folder=='iteration-fixed' and td.parent.name!='src11':continue
  f=td/'events.jsonl'
  if f.exists():
   lines=f.read_text(errors='replace').splitlines()
   print(td.parent.name,'last',lines[-1][:350] if lines else '')
   for line in lines:
    try:ev=json.loads(line)
    except json.JSONDecodeError:continue
    if ev.get('event')=='end' and ev.get('errors'):print('LIVE',td.parent.name,ev['test'],ev['errors'])
