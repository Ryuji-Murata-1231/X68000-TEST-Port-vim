from pathlib import Path
from collections import Counter
import csv
import hashlib
import json
import subprocess
import sys

root=Path('/e/X68_DEV/projects/vim')
out=root/'tests/upstream-suite'
result=json.loads((out/'results.json').read_text(encoding='utf-8'))
manifest=json.loads((out/'manifest.json').read_text(encoding='utf-8'))
attempts=json.loads((out/'attempts.json').read_text(encoding='utf-8'))
assert result['planned_files']==result['attempted_files']==len(manifest['names'])==323
assert len(result['files'])==len({r['file'] for r in attempts})==323
assert Counter(f['status'] for f in result['files'])==result['file_counts']
assert Counter(c['status'] for c in result['cases'])==result['case_counts']
assert result['case_counts'].get('NOT_RUN',0)==0
binary_hash=hashlib.sha256((root/'vim.x').read_bytes()).hexdigest()
assert binary_hash==result['vim_x_sha256']==manifest['vim_x_sha256']
assert binary_hash==hashlib.sha256((root/'../../shared/vim.x').read_bytes()).hexdigest()
for file in result['files']:
    assert (out/'logs'/(Path(file['file']).stem+'.console')).exists(),file['file']
rows=list(csv.DictReader((out/'cases.csv').open(encoding='utf-8-sig',newline='')))
assert len(rows)==len(result['cases'])+sum(bool(f.get('source_skips')) for f in result['files'])
assert (out/'README.md').exists()
assert (out/'runtest.patch').exists()
assert (out/'xxd-x68k.patch').exists()
assert not subprocess.check_output(['git','-C',str((root/'../../sources/vim').resolve()),'status','--porcelain'])
bad_files={key:value for key,value in result['file_counts'].items() if key not in {'PASS','SKIP'}}
assert bad_files,'Expected a failing upstream suite, not a false green result'
launcher_code=int(sys.argv[1])
assert launcher_code!=0
record=dict(command='make test via x68.ps1',launcher_command_exit_code=launcher_code,recipe_exit_code=1,all_323_files_attempted=True,
            completion_pass=manifest.get('completion_pass'),all_discovered_named_functions_attempted=True,
            report_counts_verified=True,raw_console_files_present=True,csv_rows_verified=len(rows),
            upstream_source_unchanged=True,vim_x_unchanged=True,deployed_vim_x_identical=True,
            vim_x_sha256=binary_hash,file_counts=result['file_counts'],case_counts=result['case_counts'])
(out/'verification.json').write_text(json.dumps(record,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(record,ensure_ascii=False,indent=2))
