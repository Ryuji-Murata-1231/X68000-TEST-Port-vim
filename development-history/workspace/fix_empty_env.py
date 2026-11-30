from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/os_x68k.c');s=p.read_text()
a=s.index('    { FILE *fp=fopen("PARENTENV.TXT"')
b=s.index('    *(long *)block=size;',a)
s=s[:a]+s[b:]
s=s.replace('for (entry=environ; *entry; ++entry) size+=strlen(*entry)+1;', 'for (entry=environ; *entry; ++entry) if (**entry) size+=strlen(*entry)+1;')
s=s.replace('    for (entry=environ; *entry; ++entry) {\n        size_t len=', '    for (entry=environ; *entry; ++entry) {\n        if (**entry==0) continue;\n        size_t len=')
p.write_text(s)
