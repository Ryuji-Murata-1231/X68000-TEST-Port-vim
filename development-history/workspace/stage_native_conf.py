from pathlib import Path
r=Path('/e/X68_DEV/projects/vim');shared=r/'../../shared'
script='''call writefile(['script entered'], 'NTRACE.TXT')
try
set nocompatible nomore encoding=utf-8 regexpengine=1
let $VIMRUNTIME='A:/VIM'
set runtimepath=$VIMRUNTIME
filetype on
call writefile(['# some comment', 'must be conf'], 'CONF.TXT')
call writefile(['before', string(&re)], 'NTRACE.TXT')
edit CONF.TXT
call writefile(['after', &filetype], 'NTRACE.TXT', 'a')
catch
call writefile([v:exception, v:throwpoint], 'NTRACE.TXT', 'a')
endtry
qa!
'''
(shared/'MCONF.EX').write_bytes(script.replace('\n','\r\n').encode('ascii'))
(shared/'TC.BAT').write_bytes(b'A:\r\nCD \\\r\nVPROBE.X -N -u NONE -i NONE -n -es -V2NCONF.LOG -S MCONF.EX\r\nECHO NATIVE-CONF-DONE\r\n')
