from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/os_x68k.c');s=p.read_text().replace('getenv("X68TRACE") && trace_count++<100','trace_count++<100');p.write_text(s)
