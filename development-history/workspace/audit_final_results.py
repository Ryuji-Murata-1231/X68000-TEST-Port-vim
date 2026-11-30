from pathlib import Path
import json,csv,collections,hashlib
r=Path('E:/X68_DEV/projects/vim');o=r/'tests/upstream-suite'
old=json.loads((r/'tests/baseline-before-fixes/results.json').read_text());new=json.loads((o/'results.json').read_text())
attempts=json.loads((o/'attempts.json').read_text())
assert all(rec['exit_code']==0 for rec in attempts),[(rec['file'],rec['exit_code']) for rec in attempts if rec['exit_code']!=0]
assert new['planned_files']==323 and new['attempted_files']==323
assert new['option_generation']['exit_code']==0 and new['option_generation']['generated']
old_bad=[f for f in old['files'] if f['status'] in {'FAIL','INCOMPLETE'}]
assert len(old_bad)==162
new_files={f['file']:f for f in new['files']};new_cases={(c['file'],c['test']):c for c in new['cases']}
for filename,test in [
 ('test_listdict.vim','Test_deep_nested_listdict_compare()'),
 ('test_listdict.vim','Test_deep_nested_listdict_compare_def()'),
 ('test_listdict.vim','Test_deep_nested_listdict_compare_script()'),
 ('test_window_cmd.vim','Test_splitkeep_options()'),
 ('test_quickfix.vim','Test_Multi_LL_Help()'),
 ('test_quickfix.vim','Test_vimgrep_without_swap_file()'),
 ('test_ins_complete.vim','Test_register_completion()'),
 ('test_vim9_import.vim','Test_vim9_autoload_error()')]:
 assert new_cases[(filename,test)]['status']=='PASS',(filename,test)
assert new_files['test_options_all.vim']['status']=='PASS'
rows=[]
for f in old_bad:
 nf=new_files[f['file']]
 cases=[c for c in old['cases'] if c['file']==f['file'] and c['status'] not in {'PASS','SKIP'}]
 if not cases: cases=[{'test':'(source or file status)','status':f['status'],'reasons':f.get('source_errors',[])+[f.get('reason','')]}]
 for c in cases:
  nc=({'status':nf['status'],'reasons':['File-level result: '+str(nf.get('counts',{}))]+nf.get('source_skips',[])} if c['test']=='(source or file status)' else new_cases.get((f['file'],c['test'])))
  if nc is None:
   assert nf['status']=='SKIP',(f['file'],c['test'],nf['status'])
   nc={'status':'SOURCE_SKIP','reasons':nf.get('source_skips',[])}
  assert nc['status'] in {'PASS','SKIP','SOURCE_SKIP'},(f['file'],c['test'],nc['status'])
  rows.append({'file':f['file'],'test':c['test'],'before':c['status'],'original_evidence':'\n'.join(c.get('reasons',[])),'after':nc['status'],'current_reason':'\n'.join(nc.get('reasons',[]))})
with (o/'regression-case-audit.csv').open('w',encoding='utf-8-sig',newline='') as out:
 w=csv.DictWriter(out,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
(o/'regression-case-audit.json').write_text(json.dumps(rows,ensure_ascii=False,indent=2)+'\n')
assert all(f['status'] in {'PASS','SKIP'} for f in new['files'])
assert all(c['status'] in {'PASS','SKIP'} for c in new['cases'])
m=json.loads((o/'manifest.json').read_text())
checks={'vim_x_sha256':r/'vim.x','run68_sha256':r/'tools/run68.exe','harness_sha256':r/'tests/upstream_tests.py','adapter_sha256':r/'tests/platform_adapt.py','compiler_specs_sha256':r/'vim-utf8.specs'}
for key,p in checks.items(): assert hashlib.sha256(p.read_bytes()).hexdigest()==m[key],key
assert hashlib.sha256((r/'../../shared/vim.x').read_bytes()).hexdigest()==m['vim_x_sha256']
check=json.loads((r/'tests/results.json').read_text());assert check['count']==18 and check['vim_x_sha256']==m['vim_x_sha256']
proof=json.loads((r/'tests/japanese/current/results.json').read_text());assert proof['vim_x_sha256']==m['vim_x_sha256']
print('162 original problem files: '+str(dict(collections.Counter(new_files[f['file']]['status'] for f in old_bad))))
print('Original problem cases: '+str(dict(collections.Counter(row['after'] for row in rows))))
print('All counts, report completion, manifests, deployed binary, 18 checks and current XM6 hashes verified')
