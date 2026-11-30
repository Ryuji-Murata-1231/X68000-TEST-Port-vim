from pathlib import Path
import subprocess,shutil
r=Path('/e/X68_DEV/projects/vim');td=r/'t/src33';(td/'util').mkdir(exist_ok=True)
shutil.copy2(r/'../../sources/vim/src/testdir/util/vim9.vim',td/'util/vim9.vim')
src=(r/'../../sources/vim/src/testdir/test_listdict.vim').read_text();a=src.index('func Test_deep_nested_listdict_compare()');b=src.index('\nendfunc',a)+len('\nendfunc')
part=src[a:b]
part=part.replace('call v9.CheckLegacyAndVim9Success(lines)', '''call v9.CheckTransLegacySuccess(lines)
  call writefile(['legacy'], 'deep-helper.txt','a')
  call test_garbagecollect_now()
  call v9.CheckTransDefSuccess(lines)
  call writefile(['def'], 'deep-helper.txt','a')
  call test_garbagecollect_now()
  call v9.CheckTransVim9Success(lines)
  call writefile(['script'], 'deep-helper.txt','a')
  call test_garbagecollect_now()''')
script="set encoding=utf-8 nomore\nlet v:testing=1\nimport './util/vim9.vim' as v9\ncall writefile(['start'], 'deep-helper.txt')\n"+part+"\ntry\n call Test_deep_nested_listdict_compare()\ncatch\n call writefile([v:exception, v:throwpoint], 'deep-helper.txt','a')\nendtry\ncall writefile(v:errors,'deep-helper-errors.txt')\nqa!\n"
(td/'deep-helper.ex').write_text(script)
p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-S','deep-helper.ex'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=60)
(r/'logs/deep-helper.console').write_bytes(p.stdout)
print('exit',p.returncode);print((td/'deep-helper.txt').read_text());print((td/'deep-helper-errors.txt').read_text() if (td/'deep-helper-errors.txt').exists() else 'no final errors file')
