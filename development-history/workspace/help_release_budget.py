from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim');t=p/'os_x68k.c';s=t.read_text()
shutil.copy2(t,p/'tests/help-performance/budget-probe-os.c');shutil.copy2(p/'vim.x',p/'tests/help-performance/budget-probe.x')
s=s.replace('#define X68_HELP_TIMING 1 /* temporary diagnostic build, removed for release */\n','')
t.write_bytes(s.encode('utf-8'))
t=p/'tests/help-performance/run_upstream.py';s=t.read_text().replace('upstream-final','upstream-budget');(p/'tests/help-performance/run_budget.py').write_bytes(s.encode('utf-8'))
