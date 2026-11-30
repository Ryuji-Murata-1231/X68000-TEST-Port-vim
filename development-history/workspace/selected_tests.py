from pathlib import Path
import sys,json
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'))
import upstream_tests as u
if '--nocache' in sys.argv:
 original_popen=u.subprocess.Popen
 def popen(command,*args,**kwargs):
  command=[str(r/'build/no-cache/vim.x') if str(c)==str(r/'vim.x') else c for c in command]
  return original_popen(command,*args,**kwargs)
 u.subprocess.Popen=popen
u.OUT=r/'tests'/('iteration-fixed' if '--fixed' in sys.argv else 'iteration-nocache' if '--nocache' in sys.argv else 'iteration-trace' if '--trace' in sys.argv else 'iteration-selected');(u.OUT/'logs').mkdir(parents=True,exist_ok=True)
u.prepare_helpers()
filters={a.split(':',1)[0]:a.split(':',1)[1] for a in sys.argv[1:] if ':' in a}
original=u.write_init
def init(td,skip=()):
 original(td,skip)
 with (td/'portinit.vim').open('a') as f:
  f.write("let $TEST_FILTER='"+current_filter+"'\n")
  if '--bt' in sys.argv: f.write('set regexpengine=1\n')
  if '--trace' in sys.argv: f.write("au SourcePost * call writefile([expand('<afile>') .. ' re=' .. &re], 'RETRACE.TXT', 'a')\n")
u.write_init=init
records=[]
for arg in sys.argv[1:]:
 if arg in ['--bt','--trace','--nocache','--fixed']: continue
 name=arg.split(':',1)[0];current_filter=filters.get(name,'')
 records+=u.worker(11 if '--fixed' in sys.argv else 10 if '--nocache' in sys.argv else 9 if '--trace' in sys.argv else 8,[name],180 if '--trace' in sys.argv or '--fixed' in sys.argv else 60,True)
 (u.OUT/'attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2))
(u.OUT/'attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2))
for rec in records:
 for e in rec['events']:
  if e['event']=='end' and e['errors']: print(e['test'],e['errors'])
