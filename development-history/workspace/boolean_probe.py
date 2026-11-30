from pathlib import Path
import subprocess,re
r=Path('E:/X68_DEV/projects/vim');td=r/'t/p15';td.mkdir(exist_ok=True)
s=(r/'../../sources/vim/runtime/autoload/dist/script.vim').resolve().read_text().splitlines()
terms=[s[312].strip().removeprefix('elseif ')]+[x.strip().removeprefix('|| ') for x in s[313:318]]
for count in range(1,7):
 expression='\n      || '.join(terms[:count])
 script='''vim9script
set nocompatible nomore encoding=utf-8 regexpengine=1
def Main()
  var line1 = '# some comment'
  var line2 = 'must be conf'
  var line3 = ''
  var line4 = ''
  var line5 = ''
  var joined = "\\n" .. line1 .. "\\n" .. line2 .. "\\n" .. line3 .. "\\n" .. line4 .. "\\n" .. line5
  var zsh = joined =~ '\\n\\s*emulate\\s\\+\\%(-[LR]\\s\\+\\)\\=[ckz]\\=sh\\>'
  if '''+expression+'''
    writefile(['true'], 'BOOL.TXT')
  else
    writefile(['false'], 'BOOL.TXT')
  endif
enddef
Main()
qa!
'''
 (td/'BOOL.EX').write_text(script);(td/'BOOL.TXT').unlink(missing_ok=True)
 try:
  p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-V1','-S','BOOL.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=3)
  print(count,p.returncode,p.stdout[-600:],(td/'BOOL.TXT').read_text() if (td/'BOOL.TXT').exists() else 'missing')
 except subprocess.TimeoutExpired as exc:print(count,'TIMEOUT',exc.stdout[-600:] if exc.stdout else '')
