from pathlib import Path
import sys,json,os
r=Path('/e/X68_DEV/projects/vim');sys.path.insert(0,str(r/'tests'))
import upstream_tests as u,platform_adapt
u.OUT=r/'tests/diagnosis-latest';(u.OUT/'logs').mkdir(parents=True,exist_ok=True)
u.prepare_helpers()
td=u.WORK/'src26/testdir'
orig=platform_adapt.adapt
def adapt(td,out,up):
 orig(td,out,up)
 p=td/'test_startup.vim';s=p.read_bytes().decode('latin1')
 a=s.index('func Test_exrc()');b=s.index('\nendfunc',a)
 part=s[a:b].replace("    call assert_equal(1, &exrc)","    call writefile([getcwd(), string(&exrc), string(get(g:, 'exrc_found', 'missing'))], 'Xdiag')\n    call assert_equal(1, &exrc)")
 part=part.replace(' --not-a-term -S Xafter --cmd "cd Xrcdir"', ' --not-a-term -V9Xtrace -S Xafter --cmd "cd Xrcdir"')
 part=part.replace('  exe "silent !" . cmd',"  call writefile([cmd, system(cmd), string(v:shell_error)], 'Xparent')")
 s=s[:a]+part+s[b:];p.write_bytes(s.encode('latin1'))
 p=td/'test_textprop.vim';s=p.read_bytes().decode('latin1')
 a=s.index('func Test_textprop_below_truncated_with_ellipsis()')
 s=s[:a]+s[a:].replace('  let actual_lines =', "  call writefile([&encoding, string(strdisplaywidth(nr2char(8230))), string(char2nr(nr2char(8230))), &ambiwidth, &fillchars], 'Xellipsis')\n  let actual_lines =",1)
 p.write_bytes(s.encode('latin1'))
platform_adapt.adapt=adapt
current_filter='Test_exrc'
write_init=u.write_init
def init(td,skip=()):
 write_init(td,skip)
 with (td/'portinit.vim').open('a') as f:f.write("let $TEST_FILTER='"+current_filter+"'\n")
u.write_init=init
records=u.worker(26,['test_startup'],600,True)
for p in [*td.glob('Xparent'),*td.glob('Xtrace'),*td.glob('Xrcdir/X*')]:
 if p.is_file(): (u.OUT/'logs'/('startup-'+p.name)).write_bytes(p.read_bytes())
current_filter=''
records+=u.worker(26,['test_textprop'],600,True)
for p in td.glob('Xellipsis'):(u.OUT/'logs'/p.name).write_bytes(p.read_bytes())
(u.OUT/'attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2))
