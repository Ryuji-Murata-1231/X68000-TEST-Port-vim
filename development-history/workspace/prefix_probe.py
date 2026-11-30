from pathlib import Path
import subprocess,re
r=Path('E:/X68_DEV/projects/vim');td=r/'t/p17';td.mkdir(exist_ok=True)
s=(r/'../../sources/vim/runtime/autoload/dist/script.vim').resolve().read_text();s=s[s.index('def DetectFromText'):]
lines=s.splitlines();starts=[i for i,x in enumerate(lines) if re.match(r'^  (?:if|elseif|else)\b',x)]
first=starts[0];body=lines[first:starts[-1]];starts=starts[:-1]
for count in [1,7,8,9,16,32,len(starts)]:
 end=starts[count] if count<len(starts) else len(lines[:first])+len(body)
 selected=lines[:end]
 selected[0]='def Main(line1: string)'
 selected=[x.replace('call dist#ft#SetFileTypeSH(line1)','setl ft=sh') for x in selected]
 script=['vim9script','set nocompatible nomore encoding=utf-8 regexpengine=1',*selected,'  endif','enddef',"setline(1, ['# some comment', 'must be conf'])",'Main(getline(1))',"writefile(['after', &filetype], 'RESULT.TXT')",'qa!']
 (td/'MIN.EX').write_text('\n'.join(script)+'\n');(td/'RESULT.TXT').unlink(missing_ok=True)
 try:
  p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-V1','-S','MIN.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=3)
  print(count,p.returncode,p.stdout[-500:],(td/'RESULT.TXT').read_text() if (td/'RESULT.TXT').exists() else 'missing',flush=True)
 except subprocess.TimeoutExpired as exc:print(count,'TIMEOUT',exc.stdout[-500:] if exc.stdout else '',flush=True)
