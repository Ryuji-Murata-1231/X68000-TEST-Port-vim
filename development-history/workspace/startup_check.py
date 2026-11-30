"""Exercise normal startup (no -u/-c/-S), including runtime discovery."""
from pathlib import Path
import subprocess, shutil, json, hashlib, sys

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'tests/startup-defaults'

def check_startup(before=False):
    native=ROOT/'../../tools/msys64/mingw64/bin/python.exe'
    win=lambda p:subprocess.check_output(['cygpath','-m',str(p)],text=True).strip()
    stored=ROOT/'tests/work/boot'
    stored.mkdir(parents=True,exist_ok=True)
    helper=ROOT/'tests/subst_helper.py'
    target=win(stored)
    drive=subprocess.check_output([str(native),win(helper),'create',target],text=True).strip()
    base=Path('/'+drive[0].lower())
    binary=OUT/'before.x' if before else ROOT/'vim.x'
    records=[]
    try:
        cases=['auto'] if before else ['auto','runtime','direct','envvim','envrt','invalid']
        for name in cases:
            case=base/name
            bindir=case/'bin'; work=case/'work'; custom=case/'custom'
            for folder in [bindir,work,custom,case/'home']: folder.mkdir(parents=True,exist_ok=True)
            shutil.copy2(binary,bindir/'vim.x')
            shutil.copy2(ROOT/'tools/run68.exe',case/'run68.exe')
            rt=bindir/('runtime' if name=='runtime' else 'VIM') if name!='direct' else bindir
            rt.mkdir(exist_ok=True)
            if name=='auto':
                shutil.copytree(ROOT/'../../sources/vim/runtime',rt,dirs_exist_ok=True)
                shutil.copytree(ROOT/'runtime',rt,dirs_exist_ok=True)
            else:
                (rt/'defaults.vim').write_text("set nocompatible\nlet g:boot_marker='adjacent'\n")
            (custom/'defaults.vim').write_text("set nocompatible\nlet g:boot_marker='explicit'\n")
            env={'HOME':win(case/'home')}
            if name=='envvim': env['VIM']=win(custom)
            if name=='envrt': env['VIMRUNTIME']=win(custom)
            if name=='invalid': env['VIMRUNTIME']=win(case/'missing')
            (case/'run68.ini').write_text('[environment]\n'+''.join(k+'='+v+'\n' for k,v in env.items()))
            (work/'STATE.TXT').unlink(missing_ok=True)
            # Script input is consumed AFTER the ordinary startup path. -c
            # would suppress defaults.vim in upstream main.c, so do not use it.
            keys=(":call writefile([json_encode({'error':v:errmsg,'rt':$VIMRUNTIME,'vim':$VIM,'compat':&compatible,'scrolloff':&scrolloff,'timeout':&ttimeoutlen,'filetypes':exists('g:did_load_filetypes'),'marker':get(g:,'boot_marker','')})], 'STATE.TXT')\r:qa!\r")
            (work/'KEYS').write_bytes(keys.encode('ascii'))
            command=[str(case/'run68.exe'),win(bindir/'vim.x'),'-i','NONE','-n','-s','KEYS']
            r=subprocess.run(command,cwd=work,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=90)
            label=('before-' if before else 'after-')+name
            (OUT/(label+'.console')).write_bytes(r.stdout)
            state=json.loads((work/'STATE.TXT').read_bytes().decode('cp932'))
            records.append(dict(case=name,exit_code=r.returncode,command=command,state=state))
            if before or name=='invalid':
                assert 'E1187' in state['error'],state
            else:
                assert r.returncode==0 and not state['error'] and state['compat']==0,state
                assert state['rt'].replace('\\','/').rstrip('/').lower()==win(custom if name.startswith('env') else rt).replace('\\','/').lower(),state
                if name=='auto':
                    assert state['scrolloff']==5 and state['timeout']==100 and state['filetypes']==1,state
                else:
                    assert state['marker']==('explicit' if name.startswith('env') else 'adjacent'),state
            print(('REPRODUCED' if before else 'PASS')+': startup '+name,flush=True)
    finally:
        subprocess.run([str(native),win(helper),'remove',target,drive],check=True)
        (OUT/('before-startup.json' if before else 'after-startup.json')).write_text(json.dumps(dict(vim_x_sha256=hashlib.sha256(binary.read_bytes()).hexdigest(),records=records),ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

if __name__=='__main__': check_startup('--before' in sys.argv)
