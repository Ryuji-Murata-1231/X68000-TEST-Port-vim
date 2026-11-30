from pathlib import Path
import sys,json
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'));import upstream_tests as u;import platform_adapt as a
u.OUT=r/'tests/iteration-help-state';(u.OUT/'logs').mkdir(parents=True,exist_ok=True);u.prepare_helpers()
orig=a.adapt
def adapt(td,out,up):
 orig(td,out,up)
 p=td/'test_options.vim';s=p.read_text();target=str((out/'help-state.json').resolve()).replace('/e/','E:/')
 stmt="  call writefile([json_encode({'helpfile':&helpfile,'rtp':&rtp,'readable':filereadable(&helpfile),'buf':bufname(),'count':line('$'),'buftype':&buftype,'lines':getline(1,4),'err':v:errmsg,'cp':&cp,'lang':&helplang})], '"+target+"')\n"
 s=s.replace('func Test_opt_scrolljump()\n  help\n','func Test_opt_scrolljump()\n  help\n'+stmt);p.write_text(s)
a.adapt=adapt
records=u.worker(20,['test_options'],600,True)
(u.OUT/'attempts.json').write_text(json.dumps(records,ensure_ascii=False))
print((u.OUT/'help-state.json').read_text())
