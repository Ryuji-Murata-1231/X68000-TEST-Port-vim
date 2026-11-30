from pathlib import Path
p=Path.cwd()/'audit_final_results.py';s=p.read_text();needle="  nc=new_cases.get((f['file'],c['test']))\n";assert needle in s;s=s.replace(needle,"  nc=({'status':nf['status'],'reasons':['File-level result: '+str(nf.get('counts',{}))]+nf.get('source_skips',[])} if c['test']=='(source or file status)' else new_cases.get((f['file'],c['test'])))\n");p.write_text(s)
r=Path('E:/X68_DEV/projects/vim');p=r/'tests/FIXES.md';p.write_text(p.read_text()+'''

## 元の1未完了: test_options_all.vim

元のINCOMPLETEは `test_options_all.vim`。生成器 util/gen_opt_test.vim の507行目の
正しい `endif` がE492となり、exit=0でもopt_test.vimが生成されていなかった。
run68xのCMPA.W修正後は同じ生成器が正常終了し、生成物を使った実テストを実行する。
今回もmanifest.jsonのoption_generationでexit_code=0 / generated=trueを確認する。
「生成ファイルがない」という上流SKIPだけでは成功にせず、生成器の失敗は全件の失敗とする。
途中で別に現れた `test_expand_dllpath.vim` の0関数は、無効な*dllオプションのため
上流が関数を生成しない条件であり、理由を記録する。元の1未完了とは区別する。
''')
