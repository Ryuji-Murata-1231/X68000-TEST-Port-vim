from pathlib import Path
import shutil
import hashlib
import json
p=Path('E:/X68_DEV/projects/vim')
o=p/'tests/key-input'
o.mkdir(exist_ok=True)
for name in ['vim.x','prepare.py','os_x68k.c']:
    shutil.copy2(p/name,o/('before-'+name))
(o/'before.json').write_text(json.dumps({'vim_x_sha256':hashlib.sha256((p/'vim.x').read_bytes()).hexdigest()},indent=2)+'\n')
(o/'rawkeys.c').write_text('''#include <stdio.h>
#include <x68k/dos.h>
int main(void) {
    int mode=_dos_ioctrlgt(0), brk=_dos_breakck(-1), c;
    FILE *f=fopen("RAWKEYS.LOG","wb");
    if (!f) return 1;
    _dos_ioctrlst(0,mode|0x20); _dos_breakck(0);
    puts("Press Up Down Left Right BS Delete then Esc"); fflush(stdout);
    do {
        while (!_dos_keysns()) {}
        c=_dos_getc();
        fprintf(f,"%08lx\\n",(unsigned long)c); fflush(f);
        printf("%08lx\\n",(unsigned long)c); fflush(stdout);
    } while (c!=27);
    _dos_ioctrlst(0,mode); _dos_breakck(brk); fclose(f);
    return 0;
}
''',encoding='utf-8')
s=Path('E:/X68_DEV/shared')
assert not (s/'KP.BAT').exists()
(s/'KP.BAT').write_bytes(b'A:\\RAWKEYS.X\r\n')
