from pathlib import Path
import json,hashlib,shutil
r=Path('E:/X68_DEV/projects/vim');o=r/'tests/upstream-suite';a=r/'tests/iteration-before-import-isolation'
result=json.loads((o/'results.json').read_text());bad=[f for f in result['files'] if f['status'] not in {'PASS','SKIP'}];assert len(bad)==1 and bad[0]['file']=='test_vim9_import.vim',bad
exitdata=json.loads((r/'logs/make-test-final-exit.json').read_text());assert exitdata['exit_code']!=0
assert o.resolve().parent==(r/'tests').resolve() and not a.exists()
assert hashlib.sha256((o/'harness-at-start.py').read_bytes()).hexdigest()==json.loads((o/'manifest.json').read_text())['harness_sha256']
o.rename(a)
shutil.copyfile(r/'logs/make-test-final.log',a/'make-test.log')
(r/'logs/make-test-final-exit.json').rename(a/'make-test-exit.json')
(a/'INTERMEDIATE.md').write_text('Complete 323-file run. Only Test_vim9_autoload_error failed because the retained parent import contexts left 3.56 MiB of contiguous RAM for the child. This run is NOT green. Original harness, manifest, reports, make exit status and logs are preserved. A new full run uses a separate parent for this unchanged child regression.\n')
print('Archived complete one-failure run:',result['file_counts'],result['case_counts'])
