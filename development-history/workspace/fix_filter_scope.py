from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/prepare.py');s=p.read_text().replace("a=f.index('make_filter_cmd(')","a=f.index('\\nmake_filter_cmd(')");p.write_text(s)
