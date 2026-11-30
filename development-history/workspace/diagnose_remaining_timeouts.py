from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import sys,json
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'))
import upstream_tests as u
u.OUT=r/'tests/iteration-timeouts-latest';(u.OUT/'logs').mkdir(parents=True,exist_ok=True)
u.prepare_helpers()
filters={31:'Test_deep_nested_listdict_compare',32:'Test_vimgrep_without_swap_file'}
orig=u.write_init
def init(td,skip=()):
 orig(td,skip)
 with (td/'portinit.vim').open('a') as f:f.write("let $TEST_FILTER='"+filters[int(td.parent.name[3:])]+"'\n")
u.write_init=init
with ThreadPoolExecutor(max_workers=2) as pool:
 fs=[pool.submit(u.worker,n,[name],600,True) for n,name in [(31,'test_listdict'),(32,'test_quickfix')]]
 records=[x for f in fs for x in f.result()]
(u.OUT/'attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2))
