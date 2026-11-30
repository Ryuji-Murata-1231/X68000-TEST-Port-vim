from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text()
lines=s.splitlines(True)
lines=[line for line in lines if not ('text=text.replace' in line and '[" 1 /path/vim.c:  "]' in line)]
p.write_text(''.join(lines))
