"""Check the target's terminal capabilities and emitted visibility transitions."""
from pathlib import Path
import json, subprocess, re, hashlib, sys

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'tests/cursor-visibility'

def check_cursor(before=False):
    OUT.mkdir(exist_ok=True)
    work=ROOT/'tests/work/cursor';work.mkdir(parents=True,exist_ok=True)
    binary=OUT/'before.x' if before else ROOT/'vim.x'
    label='before' if before else 'after'
    # Probe actual capabilities loaded by term=x68k; do not replace them.
    run=ROOT/'tools/run68.exe'
    # Exercise normal screen output, insertion, movement, command entry and
    # redraw before exit. This validates the bytes the real Vim emits.
    keys=b":call writefile([json_encode({'term':&term,'vi':str2list(&t_vi),'ve':str2list(&t_ve)})], 'CAPS.TXT')\riabc\x1bh:echo \"CURSOR-CHECK\"\r\x0c:qa!\r"
    (work/'KEYS').write_bytes(keys)
    r=subprocess.run([str(run),str(binary),'-N','-u','NONE','-i','NONE','-n','-s','KEYS'],cwd=work,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
    (OUT/(label+'.console')).write_bytes(r.stdout)
    assert r.returncode==0,r.stdout
    caps=json.loads((work/'CAPS.TXT').read_text())
    (OUT/(label+'-caps.json')).write_text(json.dumps(caps,indent=2)+'\n',encoding='utf-8')
    transitions=re.findall(rb'\x1b\[>5[hl]',r.stdout)
    report={'exit':r.returncode,'vim_x_sha256':hashlib.sha256(binary.read_bytes()).hexdigest(),'hide_count':transitions.count(b'\x1b[>5h'),'show_count':transitions.count(b'\x1b[>5l'),'last_visibility':transitions[-1].decode('ascii') if transitions else None,'caps':caps}
    (OUT/(label+'-result.json')).write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')
    expected=caps['term']=='x68k' and caps['vi']==list(b'\x1b[>5h') and caps['ve']==list(b'\x1b[>5l')
    assert r.returncode==0 and transitions,report
    if before:
        assert caps['term']=='x68k' and caps['vi']==list(b'\x1b[>5l') and caps['ve']==list(b'\x1b[>5h') and transitions[-1]==b'\x1b[>5h',report
        print('REPRODUCED: reversed capabilities and hidden cursor on exit',flush=True)
    else:
        assert expected and transitions[-1]==b'\x1b[>5l' and report['hide_count']>0 and report['show_count']>0,report
        print('PASS: target cursor hide/show capabilities, redraw and exit sequence',flush=True)

if __name__=='__main__':check_cursor('--before' in sys.argv)
