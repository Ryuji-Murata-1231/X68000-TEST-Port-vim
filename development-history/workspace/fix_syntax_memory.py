from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text();marker='# COMMAND.X uses DOS quoting'
s=s.replace(marker,"""f=(up/'src/syntax.c').read_text().replace(', RE_MAGIC)', ', RE_MAGIC | RE_X68_FILE)')
put(src/'syntax.c',f)
"""+marker,1)
s=s.replace("changed=['autocmd.c'", "changed=['syntax.c','autocmd.c'")
p.write_text(s)
