from pathlib import Path
import subprocess
r=Path('E:/X68_DEV/projects/vim');td=r/'t/p16';td.mkdir(exist_ok=True)
for mode in ['none','loaded','off']:
 script='''set nocompatible nomore encoding=utf-8 regexpengine=1
let $VIMRUNTIME='E:/X68_DEV/projects/vim/t/runtime'
set runtimepath=$VIMRUNTIME
'''+('filetype on\n' if mode!='none' else '')+('filetype off\n' if mode=='off' else '')+'''
call writefile(['# some comment', 'must be conf'], 'CONF.TXT')
noautocmd edit CONF.TXT
call writefile(['before'], 'RESULT.TXT')
call dist#script#DetectFiletype()
call writefile(['after', &filetype], 'RESULT.TXT', 'a')
qa!
'''
 (td/'MIN.EX').write_text(script)
 try:
  p=subprocess.run([str(r/'tools/run68.exe'),str(r/'vim.x'),'-N','-u','NONE','-i','NONE','-n','-es','-V1','-S','MIN.EX'],cwd=td,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
  print(mode,p.returncode,p.stdout[-800:],flush=True)
 except subprocess.TimeoutExpired as exc:print(mode,'TIMEOUT',exc.stdout[-800:] if exc.stdout else '',flush=True)
 print((td/'RESULT.TXT').read_text(),flush=True)
