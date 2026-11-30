from pathlib import Path
import sys,json
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'))
import upstream_tests as u,platform_adapt
u.OUT=r/'tests/diagnosis-probe';(u.OUT/'logs').mkdir(parents=True,exist_ok=True)
u.WORK=Path('/j');u.TD=u.WORK/'src/testdir';u.RUN68_TARGET=r/'tests/upstream-suite/engine/run68.exe'
orig=platform_adapt.adapt
def adapt(td,out,up):
 orig(td,out,up)
 p=td/'test_startup.vim';s=p.read_bytes().decode('latin1')
 a=s.index('func Test_exrc()');b=s.index('\nendfunc',a)
 part=s[a:b].replace("    call assert_equal(1, &exrc)","    call writefile([getcwd(), string(&exrc), string(get(g:, 'exrc_found', 'missing'))], 'diagchild.txt')\n    call assert_equal(1, &exrc)")
 part=part.replace(' --not-a-term -S Xafter --cmd "cd Xrcdir"', ' --not-a-term -V9diagtrace.txt -S Xafter --cmd "cd Xrcdir"')
 part=part.replace('  exe "silent !" . cmd',"  call writefile([cmd, system(cmd), string(v:shell_error)], 'diagparent.txt')")
 s=s[:a]+part+s[b:];p.write_bytes(s.encode('latin1'))
 (td/'test_probe.vim').write_text('''func Test_x68_probe()
  call writefile([&rtp, &hf, string(glob($VIMRUNTIME .. '/doc/*.txt',0,1)), string(glob($VIMRUNTIME .. '/doc/*',0,1)), string(filereadable($VIMRUNTIME .. '/doc/help.txt')), &columns .. 'x' .. &lines], 'diagglob.txt')
  try
    helpgrep window
    call writefile([string(len(getqflist()))], 'diaghelp.txt')
  catch
    call writefile([v:exception], 'diaghelp.txt')
  endtry
endfunc
''')
platform_adapt.adapt=adapt
current_filter='Test_exrc'
write_init=u.write_init
def init(td,skip=()):
 write_init(td,skip)
 with (td/'portinit.vim').open('a') as f:f.write("let $TEST_FILTER='"+current_filter+"'\n")
u.write_init=init
records=u.worker(27,['test_startup'],600,True)
td=u.WORK/'src27/testdir'
for p in [*td.glob('diag*'),*td.glob('Xrcdir/diag*')]:
 if p.is_file(): (u.OUT/'logs'/p.name).write_bytes(p.read_bytes())
current_filter=''
records+=u.worker(27,['test_probe'],600,True)
for p in td.glob('diag*'):
 if p.is_file(): (u.OUT/'logs'/p.name).write_bytes(p.read_bytes())
(u.OUT/'attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2))
