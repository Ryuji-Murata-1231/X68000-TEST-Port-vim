from pathlib import Path
import subprocess
r=Path('E:/X68_DEV/projects/vim');td=r/'t/p18';td.mkdir(exist_ok=True)
s=(r/'../../sources/vim/runtime/autoload/dist/script.vim').resolve().read_text();s=s[s.index('def DetectFromText'):]
s=s.replace('def DetectFromText(line1: string)','def Main(line1: string)').replace('call dist#ft#SetFileTypeSH(line1)','setl ft=sh')
s=s.replace('  else\n    var lnum = 1', "  else\n    writefile(['else'], 'STEPS.TXT')\n    var lnum = 1")
s=s.replace('    while getline(lnum)', "    writefile(['before: ' .. lnum .. ' / ' .. line('$') .. ' text=' .. getline(lnum)], 'STEPS.TXT', 'a')\n    while getline(lnum)")
s=s.replace('      lnum += 1', "      writefile(['body: ' .. lnum], 'STEPS.TXT', 'a')\n      lnum += 1",1)
s=s.replace('    if getline(lnum)', "    writefile(['after while'], 'STEPS.TXT', 'a')\n    if getline(lnum)",1)
s=s.replace('elseif expand("%") =~', 'elseif TraceName(expand("%")) =~')
s=s.replace('  endif\nenddef', "  endif\n  writefile(['exiting'], 'STEPS.TXT', 'a')\nenddef")
s+='''
def TraceName(value: string): string
  writefile(['name=' .. value], 'STEPS.TXT', 'a')
  return value
enddef
'''
for mode in ['empty','file']:
 script='vim9script\nset nocompatible nomore encoding=utf-8 regexpengine=1\n'+s+"\nwritefile(['# some comment', 'must be conf'], 'CONF.TXT')\n"
 script += "setline(1, ['# some comment', 'must be conf'])\n" if mode=='empty' else 'noautocmd edit CONF.TXT\n'
 script += "redir! > DIS.TXT\nsilent disassemble Main\nredir END\nMain(getline(1))\nwritefile(['after', &filetype], 'RESULT.TXT')\nqa!\n"
 (td/'MIN.EX').write_text(script);(td/'STEPS.TXT').unlink(missing_ok=True)
 try:
  p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-V1','-S','MIN.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=10)
  print(mode,p.returncode,p.stdout[-700:],flush=True)
 except subprocess.TimeoutExpired as exc: print(mode,'TIMEOUT',exc.stdout[-700:] if exc.stdout else '',flush=True)
 print((td/'STEPS.TXT').read_text() if (td/'STEPS.TXT').exists() else 'no steps',flush=True)
