from pathlib import Path
import shutil

r=Path('E:/X68_DEV/projects/vim')
baseline=r/'tests/baseline-before-fixes'
if not baseline.exists():
    shutil.copytree(r/'tests/upstream-suite',baseline)
    shutil.copy2(r/'vim.x',baseline/'vim.x')
    for name in ['config.h','os_x68k.c','os_x68k.h','prepare.py','prepare_run68.py','Makefile']:
        shutil.copy2(r/name,baseline/name)
p=r/'build/src/ex_docmd.c'
s=p.read_text()
needle='\n\t// :Print and :mode are not supported in Vim9 script.'
trace=r'''
        if (eap->cmdidx == CMD_SIZE) {
            fprintf(stderr, "X68CMD idx=%d len=%d text=[%s] endifidx=%d table=[%s] cmp=%d bytes=",
                    (int)eap->cmdidx, len, eap->cmd, (int)CMD_endif,
                    cmdnames[CMD_endif].cmd_name,
                    STRNCMP(cmdnames[CMD_endif].cmd_name,eap->cmd,5));
            for (int xx=0;xx<20 && eap->cmd[xx];++xx)
                fprintf(stderr,"%02x",(unsigned char)eap->cmd[xx]);
            fprintf(stderr,"\n");
        }
'''
assert needle in s
if 'X68CMD idx=' not in s:
    p.write_text(s.replace(needle,'\n'+trace+needle,1))
print('Baseline saved; command trace enabled in private build')
