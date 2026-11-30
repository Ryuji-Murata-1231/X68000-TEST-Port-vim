from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/Makefile');s=p.read_text();anchor='build/obj/%.o: build/src/%.c'
s=s.replace(anchor,'$(OBJECTS): Makefile\n'+anchor,1);p.write_text(s)
