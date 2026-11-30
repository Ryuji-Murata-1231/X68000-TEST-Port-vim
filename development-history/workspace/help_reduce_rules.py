from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim');t=p/'runtime/syntax/help.vim';s=t.read_text()
(p/'tests/help-performance/extended-help.vim').write_bytes(s.encode('utf-8'))
s='\n'.join(line for line in s.splitlines() if not line.startswith(('syn match helpHeadline','syn match helpSectionDelim','syn match helpSpecial','syn match helpURL')))+'\n'
t.write_bytes(s.encode('utf-8'));shutil.copy2(t,p/'../../shared/VIM/syntax/help.vim')
