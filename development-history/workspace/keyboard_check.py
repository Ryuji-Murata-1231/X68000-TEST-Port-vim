"""Exercise terminal decoding, CP932 editing and caller key restoration."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'tests/key-input'

def check_keyboard():
    work=ROOT/'tests/work/keyboard'
    work.mkdir(parents=True,exist_ok=True)
    run=ROOT/'tools/run68.exe'
    guard=OUT/'keyguard.x'
    subprocess.run(['m68k-xelf-gcc','-m68000','-O2','-g','-Wall','-Wextra','-o',str(guard),str(OUT/'keyguard.c')],check=True)
    script=r'''
set nomore
for pair in [["\e[A", "\<Up>"], ["\e[B", "\<Down>"], ["\e[C", "\<Right>"], ["\e[D", "\<Left>"]]
  call test_feedinput(pair[0])
  call assert_equal(pair[1], getchar())
endfor
call test_feedinput("\x08")
call assert_equal("\<BS>", getchar())
call assert_equal('indent,eol,start', &backspace)
call setline(1, ['日本語a1ｶﾅ','ｶﾅb2漢字'])
call feedkeys("gg0i\<Right>\<Right>\<Right>\<BS>\<Esc>", 'xt')
call assert_equal(['日本a1ｶﾅ','ｶﾅb2漢字'],getline(1,'$'))
call feedkeys("A\<BS>\<BS>\<Esc>", 'xt')
call assert_equal('日本a1',getline(1))
call feedkeys("A\<Left>\<BS>\<Esc>", 'xt')
call assert_equal('日本1',getline(1))
call feedkeys("j0i\<BS>\<Esc>", 'xt')
call assert_equal(['日本1ｶﾅb2漢字'],getline(1,'$'))
call feedkeys(":let g:key_number=12\<BS>3\<CR>", 'xt')
call assert_equal(13,g:key_number)
call writefile([json_encode({'errors':v:errors,'backspace':&backspace,'lines':getline(1,'$'),'term':&term})], 'RESULT.JSON')
if !empty(v:errors)
  cquit 17
endif
qa!
'''
    (work/'CHECK.EX').write_bytes(script.encode('cp932'))
    for name in ['RESULT.JSON','RESTORE.TXT']:
        (work/name).unlink(missing_ok=True)
    binary=subprocess.check_output(['cygpath','-m',str(ROOT/'vim.x')],text=True).strip()
    proc=subprocess.run([str(run),str(guard),binary],cwd=work,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
    (OUT/'keyboard.console').write_bytes(proc.stdout)
    assert proc.returncode==0, (proc.returncode,proc.stdout[-1500:])
    state=json.loads((work/'RESULT.JSON').read_text(encoding='utf-8'))
    restore=(work/'RESTORE.TXT').read_text().strip()
    assert not state['errors'] and restore=='exit=0 restored=1',(state,restore)
    report=dict(vim_x_sha256=hashlib.sha256((ROOT/'vim.x').read_bytes()).hexdigest(),exit=proc.returncode,state=state,restore=restore)
    (OUT/'check-results.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('PASS: terminal arrow decoding, CP932 Backspace, line join, command editing and key restoration',flush=True)

if __name__=='__main__': check_keyboard()
