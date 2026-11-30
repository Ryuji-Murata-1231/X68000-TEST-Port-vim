from pathlib import Path
import re,subprocess
r=Path('E:/X68_DEV/projects/vim');td=r/'t/p13';override=td/'r/autoload/dist';override.mkdir(parents=True,exist_ok=True)
s=(r/'../../sources/vim/runtime/autoload/dist/script.vim').resolve().read_text()
lines=s.splitlines();inside=False
for i,line in enumerate(lines):
 if line.startswith('def DetectFromText('):inside=True;lines[i]=line+"\n  writefile(['entered'], 'STEP.TXT')"
 elif inside and re.match(r'  (?:if|elseif) ',line):
  lines[i]=re.sub(r'\b(line[1-5])\b',lambda m:'Trace('+m.group(1)+', '+str(i+1)+')',line,count=1)
 if inside and 312 <= i <= 318:
  number=[0]
  def wrapped(m):
   number[0]+=1
   return 'Trace('+m.group(1)+', '+str((i+1)*10+number[0])+')'
  lines[i]=re.sub(r'\b(line[1-5])\b',wrapped,line)
lines += ['','def Trace(value: string, position: number): string',"  writefile([string(position) .. ': ' .. string(value)], 'STEP.TXT', 'a')",'  return value','enddef']
(override/'script.vim').write_text('\n'.join(lines)+'\n')
script='''set nocompatible nomore encoding=utf-8 regexpengine=1
let $VIMRUNTIME='E:/X68_DEV/projects/vim/t/runtime'
let &runtimepath='E:/X68_DEV/projects/vim/t/p13/r,' .. $VIMRUNTIME
filetype on
call writefile(['# some comment', 'must be conf'], 'CONF.TXT')
try
edit CONF.TXT
call writefile(['after', &filetype], 'FINAL.TXT')
catch
call writefile([v:exception,v:throwpoint], 'FINAL.TXT')
endtry
qa!
'''
(td/'MIN.EX').write_text(script)
try:
 p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-V1','-S','MIN.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=15)
 print(p.returncode,p.stdout[-1500:])
except subprocess.TimeoutExpired as exc: print('TIMEOUT',exc.stdout[-1500:] if exc.stdout else '')
for f in ['STEP.TXT','FINAL.TXT']:
 print(f,(td/f).read_text() if (td/f).exists() else 'missing')
