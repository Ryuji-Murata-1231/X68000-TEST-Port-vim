from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim');t=p/'runtime/syntax/help.vim';s=t.read_text()
s=s.replace('" A non-indented line ends any example; reparse its beginning (including >).\nsyn sync match x68HelpSync grouphere NONE "^\\ze\\S"', '" Plain prose resets state. A marker overrides that reset for its example.\nsyn sync match x68HelpEnd grouphere NONE "^[^ \\t]"\nsyn sync match x68HelpStart grouphere helpExample ">\\%(\\%(^\\| \\)>\\)\\@2<=[a-z0-9]*$"')
# A sync region must have been defined before its grouphere reference.
lines=s.splitlines();sync=[l for l in lines if l.startswith('syn sync match')]
lines=[l for l in lines if not l.startswith('syn sync match')]
idx=next(i for i,l in enumerate(lines) if l.startswith('syn region helpExample'))+1
lines[idx:idx]=sync
t.write_bytes(('\n'.join(lines)+'\n').encode('utf-8'));shutil.copy2(t,p/'../../shared/VIM/syntax/help.vim')
