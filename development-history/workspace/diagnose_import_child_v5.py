from pathlib import Path
import sys,json
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'))
import upstream_tests as u,platform_adapt as p
orig=p.adapt

def adapt(td,out,upstream):
 orig(td,out,upstream)
 path=td/'test_vim9_import.vim';s=path.read_bytes().decode('latin1');a=s.index('def Test_vim9_autoload_error()');b=s.index('\nenddef',a)
 part=s[a:b].replace("  g:RunVim([], [], '-S Xscript')", "  writefile([system('E:\\X68_DEV\\projects\\vim\\tools\\resprobe.x')], 'resource.log')\n  g:RunVim([], [], '-S Xscript')\n  writefile(['shell_error=' .. v:shell_error, 'cwd=' .. getcwd(), 'shell=' .. &shell .. ' flag=' .. &shellcmdflag, 'prog=' .. g:GetVimCommand()], 'autoload-child.log')")
 path.write_bytes((s[:a]+part+s[b:]).encode('latin1'))
p.adapt=adapt
base=r/'tests/iteration-import-child-v5';original=u.write_init
filter_text=''
def init(td,skip=()):
 original(td,skip)
 with (td/'portinit.vim').open('a') as f:f.write("let $TEST_FILTER='"+filter_text+"'\n")
u.write_init=init
for label,selection in [('full',''),('single','Test_vim9_autoload_error')]:
 u.OUT=base/label;(u.OUT/'logs').mkdir(parents=True,exist_ok=True);u.prepare_helpers();filter_text=selection
 recs=u.worker(28,['test_vim9_import'],600,True)
 (u.OUT/'attempts.json').write_text(json.dumps(recs,ensure_ascii=False,indent=2))
 td=u.WORK/'src28/testdir';status=(td/'autoload-child.log').read_text() if (td/'autoload-child.log').exists() else 'no status'
 (u.OUT/'child-status.txt').write_text(status);
 (u.OUT/'resource.txt').write_bytes((td/'resource.log').read_bytes() if (td/'resource.log').exists() else b'');print(label+': '+status,flush=True)
 for rec in recs:
  for e in rec.get('events',[]):
   if e['event']=='end' and e['errors']:print(e['test'],e['errors'],flush=True)

