import importlib.util
from pathlib import Path
import json, shutil
r=Path('/e/X68_DEV/projects/vim')
spec=importlib.util.spec_from_file_location('upstream_tests',r/'tests/upstream_tests.py')
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
m.OUT=r/'tests/iteration-foundations';(m.OUT/'logs').mkdir(parents=True,exist_ok=True)
shutil.copy2(r/'vim.x',r/'t/src/vim.x')
records=m.worker(0,['test_eval_stuff','test_execute_func','test_file_perm','test_file_size','test_writefile','test_vim9_builtin'],60,True)
(m.OUT/'attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2))
