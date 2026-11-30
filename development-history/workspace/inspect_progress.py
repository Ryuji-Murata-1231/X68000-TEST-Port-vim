from pathlib import Path
import json,sys,collections
r=Path('/e/X68_DEV/projects/vim');out=r/'tests'/('upstream-suite' if len(sys.argv)<2 else sys.argv[1])
records=[]
for p in out.glob('attempts-[0-9].json'):
 try:records+=json.loads(p.read_text())
 except (OSError,json.JSONDecodeError):pass
errors=[(rec['file'],e['test'],e['errors']) for rec in records for e in rec.get('events',[]) if e['event']=='end' and e['errors']]
print('files',len({x['file'] for x in records}),'attempts',len(records),'failing cases',len(errors))
for row in errors:print(row[0],row[1],str(row[2])[:430])
(r/'logs/current-errors.json').write_text(json.dumps(errors,ensure_ascii=False,indent=2))
