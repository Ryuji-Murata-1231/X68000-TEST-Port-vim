from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/upstream_tests.py';s=p.read_text().replace("    if name=='test_spell': timeout=max(timeout,3600)\n",'').replace('g:testname ==# "test_filetype.vim" || a:test =~# "^Test_spelldump" ?', 'g:testname ==# "test_filetype.vim" ?');p.write_text(s)
for name in ['README.md','PORTING.md','tests/upstream_report.py']:
 p=r/name;s=p.read_text();s=s.replace('確認16項目','確認17項目').replace('16項目','17項目').replace('16 項目','17 項目').replace('16 checks','17 checks');p.write_text(s)
print('normal watchdog restored; current regression count is 17')
