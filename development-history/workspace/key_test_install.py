from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim')
shutil.copy2(Path.cwd()/'keyboard_check.py',p/'tests/keyboard_check.py')
f=p/'tests/key-input/keydump.c'
s=f.read_text().replace('for(j=0;j<6;j++) fprintf(f," %02x",(unsigned char)key[j]); fputc', 'for(j=0;j<6;j++) { fprintf(f," %02x",(unsigned char)key[j]); }\n        fputc')
f.write_text(s)
shutil.copy2(Path('E:/X68_DEV/shared/KEYTEST/RAWKEYS.LOG'),p/'tests/key-input/RAWKEYS.LOG')
