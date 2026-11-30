from pathlib import Path
import sys,json,os
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'))
import upstream_tests as u
u.OUT=r/'tests'/os.getenv('X68_OUT','iteration-feature-heap');(u.OUT/'logs').mkdir(parents=True,exist_ok=True)
u.prepare_helpers()
records=[]
filters={a.split(':',1)[0]:a.split(':',1)[1] for a in sys.argv[1:] if ':' in a}
original=u.write_init
def init(td,skip=()):
 original(td,skip)
 with (td/'portinit.vim').open('a') as f:f.write("let $TEST_FILTER='"+current_filter+"'\n")
u.write_init=init
for arg in sys.argv[1:]:
 name=arg.split(':',1)[0];current_filter=arg.split(':',1)[1] if ':' in arg else ''
 records+=u.worker(int(os.getenv('X68_WORKER','13')),[name],600,True)
 (u.OUT/'attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2))
 for rec in records[-1:]:
  for e in rec.get('events',[]):
   if e['event']=='end' and e['errors']:print(e['test'],e['errors'],flush=True)
