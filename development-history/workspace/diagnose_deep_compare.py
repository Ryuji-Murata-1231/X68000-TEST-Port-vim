from pathlib import Path
import sys,json
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'));import upstream_tests as u;import platform_adapt as a
u.OUT=r/'tests/iteration-deep-compare';(u.OUT/'logs').mkdir(parents=True,exist_ok=True);u.prepare_helpers()
original=a.adapt
def adapt(td,out,up):
 original(td,out,up)
 p=td/'test_listdict.vim';s=p.read_text();start=s.index('func Test_deep_nested_listdict_compare()');end=s.index('\nendfunc',start)
 part=s[start:end]
 for marker in ['VAR l1','VAR l2','VAR l3','VAR l4','VAR d1','VAR d2','VAR d3','VAR d4','call assert_false','call assert_true']:
  part=part.replace('    '+marker, "    call writefile([json_encode({'event':'progress','detail':'"+marker+"','seconds':reltimefloat(reltime())})], g:x68_events, 'a')\n    "+marker)
 s=s[:start]+part+s[end:];p.write_text(s)
a.adapt=adapt
orig=u.write_init
def init(td,skip=()):
 orig(td,skip)
 with (td/'portinit.vim').open('a') as f:f.write("let $TEST_FILTER='Test_deep_nested_listdict_compare'\n")
u.write_init=init
records=u.worker(22,['test_listdict'],600,True);(u.OUT/'attempts.json').write_text(json.dumps(records))
print(records[-1]['exit_code'])
