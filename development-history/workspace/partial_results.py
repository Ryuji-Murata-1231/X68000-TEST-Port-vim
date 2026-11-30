from pathlib import Path
import json,collections,re
r=Path('/e/X68_DEV/projects/vim');out=r/'tests/iteration-memory-investigation'
records=[]
for p in out.glob('attempts-[0-9].json'):
 try: records+=json.loads(p.read_text())
 except (OSError,json.JSONDecodeError): pass
errors=[]
for rec in records:
 for e in rec.get('events',[]):
  if e['event']=='end' and e['errors']:
   errors.append((rec['file'],e['test'],e['errors']))
print('files',len({x['file'] for x in records}),'attempts',len(records),'failing functions',len(errors))
print('codes',collections.Counter(re.findall(r'E\d+:','\n'.join(str(x) for x in errors))).most_common(15))
for row in errors[:25]:print(row)
(r/'logs/partial-errors.json').write_text(json.dumps(errors,ensure_ascii=False,indent=2))
