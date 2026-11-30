from pathlib import Path
import json,hashlib,shutil
p=Path('E:/X68_DEV/projects/vim');out=p/'tests/help-performance'
summary={}
for suite in ['upstream-budget','upstream-final','upstream-runtime']:
 records=json.loads((out/suite/'attempts.json').read_text())
 stats=[]
 for rec in records:
  assert rec['exit_code']==0,rec
  ends=[e for e in rec['events'] if e.get('event')=='end']
  assert ends and all(not e.get('errors') for e in ends),rec['file']
  row=dict(file=rec['file'],passed=sum(not e.get('skipped',False) for e in ends),skipped=sum(e.get('skipped',False) for e in ends),reasons=[{'test':e['test'],'reason':e.get('reason')} for e in ends if e.get('skipped')])
  stats.append(row);print(suite,row,flush=True)
 summary[suite]=dict(manifest=json.loads((out/suite/'manifest.json').read_text()),files=stats)
(out/'test-summary.json').write_bytes((json.dumps(summary,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
shutil.copy2(p/'tests/results.json',out/'check-results.json')
assert json.loads((out/'check-results.json').read_text())['vim_x_sha256']==hashlib.sha256((p/'vim.x').read_bytes()).hexdigest()
