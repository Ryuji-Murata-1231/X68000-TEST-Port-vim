from pathlib import Path
p=Path.cwd()/'audit_final_results.py';s=p.read_text();anchor="old_bad=[f for f in old['files']"
pos=s.index(anchor)
s=s[:pos]+"assert new['planned_files']==323 and new['attempted_files']==323\nassert new['option_generation']['exit_code']==0 and new['option_generation']['generated']\n"+s[pos:]
anchor="rows=[]\n";insert="""for filename,test in [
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
"""
assert anchor in s;s=s.replace(anchor,insert+anchor,1);p.write_text(s);compile(s,str(p),'exec')
