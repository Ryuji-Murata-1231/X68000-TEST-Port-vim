from pathlib import Path
import re,json,subprocess
r=Path('E:/X68_DEV/projects/vim');td=r/'t/p12';td.mkdir(exist_ok=True)
source=(r/'../../sources/vim/runtime/autoload/dist/script.vim').resolve().read_text()
source=source[source.index('def DetectFromText'):]
patterns=re.findall(r'''=~\??\s*('(?:[^']|'')*'|"(?:[^"\\]|\\.)*")''',source)
script=['set nocompatible nomore encoding=utf-8 regexpengine=1',"call writefile([], 'PATLOG.TXT')"]
for i,pattern in enumerate(patterns):
 script += ["call writefile(["+str(i)+"], 'PATLOG.TXT','a')",'let result = "# some comment" =~ '+pattern]
script+=['qa!'];(td/'PAT.EX').write_text('\n'.join(script)+'\n')
(td/'patterns.json').write_text(json.dumps(patterns,indent=2))
try:
 p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-V1','-S','PAT.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
 print(p.returncode,p.stdout[-1500:])
except subprocess.TimeoutExpired as exc:print('TIMEOUT',exc.stdout[-1500:] if exc.stdout else '')
done=(td/'PATLOG.TXT').read_text().splitlines();print('last',done[-5:],'total',len(patterns));print(patterns[int(done[-1])])
