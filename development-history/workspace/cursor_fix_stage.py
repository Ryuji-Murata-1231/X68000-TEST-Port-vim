from pathlib import Path
import shutil,json,hashlib
p=Path('E:/X68_DEV/projects/vim'); o=p/'tests/cursor-visibility';o.mkdir(exist_ok=True)
shutil.copy2(p/'vim.x',o/'before.x')
shutil.copy2(p/'prepare.py',o/'before-prepare.py')
(o/'before.json').write_text(json.dumps({'vim_x_sha256':hashlib.sha256((p/'vim.x').read_bytes()).hexdigest()},indent=2)+'\n',encoding='utf-8')
t=p/'prepare.py';s=t.read_text(encoding='utf-8');old=r'{(int)KS_VI, "\033[>5l"}, {(int)KS_VE, "\033[>5h"},';new=r'{(int)KS_VI, "\033[>5h"}, {(int)KS_VE, "\033[>5l"},';assert old in s;s=s.replace(old,new);s=s.replace('    '+new,'    /* Human68k: >5h hides, >5l shows (opposite of DEC ?25h/l). */\n    '+new);t.write_text(s,encoding='utf-8',newline='\n')
print('Reversed Human68k cursor capabilities fixed in source generator; old binary archived')
