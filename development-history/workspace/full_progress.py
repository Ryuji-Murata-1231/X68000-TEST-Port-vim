from pathlib import Path
import json,collections,time
r=Path('E:/X68_DEV/projects/vim');o=r/'tests/upstream-suite';counts=collections.Counter();bad=[];files=set()
if not (o/'manifest.json').exists():
 print('Preparing full suite and generating option tests')
 raise SystemExit(0)
paths=[o/'attempts.json'] if (o/'attempts.json').exists() else list(o.glob('attempts-*.json'))
for p in paths:
 try: records=json.loads(p.read_text())
 except (OSError,ValueError): continue
 for rec in records:
  files.add(rec['file'])
  if rec.get('old_style'):
   counts['old PASS' if rec['passed'] else 'old FAIL']+=1
  active=None
  for e in rec.get('events',[]):
   if e['event']=='begin': active=e['test']
   if e['event']=='end': active=None
   if e['event']=='end':
    status='FAIL' if e['errors'] else 'SKIP' if e['skipped'] else 'PASS';counts[status]+=1
    if e['errors']:bad.append((rec['file'],e['test'],e['errors'][0]))
   if e['event']=='discovered' and e['source_errors']:bad.append((rec['file'],'SOURCE',str(e['source_errors'])))
  if active and active!='Test_zz_quit_detected()':bad.append((rec['file'],active,'NO END: exit='+str(rec['exit_code'])))
print('recorded files:',len(files),'cases:',dict(counts))
for x in bad: print('ERROR',*x)
for lane in range(8):
 p=r/f't/src{lane}/testdir/events.jsonl'
 try:
  if p.stat().st_mtime < (o/'manifest.json').stat().st_mtime: continue
  events=[json.loads(x) for x in p.read_text().splitlines() if x]; active=''
  for e in events:
   if e['event']=='begin':active=e['test']
   if e['event']=='end':active=''
  progress=next((e.get('detail','') for e in reversed(events) if e['event']=='progress'),'')
  print('lane',lane,active,progress,'age='+str(round(time.time()-p.stat().st_mtime))+'s')
 except (OSError,ValueError): pass
