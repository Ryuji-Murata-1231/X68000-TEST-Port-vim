from pathlib import Path
import subprocess,json,sys
r=Path('E:/X68_DEV/projects/vim');td=r/'t/p11';td.mkdir(exist_ok=True)
for engine in [1]:
 script=f'''set nocompatible nomore encoding=utf-8 regexpengine={engine}
let $VIMRUNTIME='E:/X68_DEV/projects/vim/t/runtime'
set runtimepath=$VIMRUNTIME
filetype on
call writefile(['# some comment', 'must be conf'], 'CONF.TXT')
call writefile(['before', string(&re)], 'TRACE.TXT')
edit CONF.TXT
call writefile(['after', &filetype], 'TRACE.TXT', 'a')
qa!
'''
 (td/'MIN.EX').write_text(script)
 try:
  p=subprocess.run([str(r/'tools/run68.exe'),str(r/(sys.argv[1] if len(sys.argv)>1 else 'vim.x')),'-N','-u','NONE','-i','NONE','-n','-es','-V1','-S','MIN.EX'],cwd=td,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,stdin=subprocess.DEVNULL,timeout=10)
  print(engine,p.returncode,p.stdout[-600:])
 except subprocess.TimeoutExpired as exc:
  print(engine,'TIMEOUT');(td/'DIRECT.LOG').write_bytes(exc.stdout or b'')
 print((td/'TRACE.TXT').read_text())
