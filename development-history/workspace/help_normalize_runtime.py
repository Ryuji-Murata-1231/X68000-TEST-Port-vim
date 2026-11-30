from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
for name in ['syntax/help.vim','syntax/helpcode.vim','filetype.vim']:
 f=p/'runtime'/name;f.write_bytes(f.read_text(encoding='utf-8').encode('utf-8'))
# Make the generator portable: consistent LF avoids mixed line separators
# when Windows and MSYS host Python both edit an overlay.
t=p/'prepare_runtime.py';s=t.read_text();s=s.replace(".write_text(ported)",".write_text(ported,encoding='utf-8',newline='\\n')")
t.write_bytes(s.encode('utf-8'))
import shutil
for name in ['syntax/help.vim','syntax/helpcode.vim','filetype.vim']:
 shutil.copy2(p/'runtime'/name,p/'../../shared/VIM'/name)
