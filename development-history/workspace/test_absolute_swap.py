from pathlib import Path
import sys,json
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'))
import upstream_tests as u
u.OUT=r/'tests/iteration-absolute-swap';(u.OUT/'logs').mkdir(parents=True,exist_ok=True)
records=u.worker(8,['test_autochdir','test_buffer'],90,True)
(u.OUT/'attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2))
