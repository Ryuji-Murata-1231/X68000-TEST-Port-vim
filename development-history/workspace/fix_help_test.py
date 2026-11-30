from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/check.py');s=p.read_text();a=s.index("ex('help',");b=s.index('from startup_check',a);part=s[a:b]
part=part.replace('source $VIMRUNTIME/defaults.vim\n','source $VIMRUNTIME/defaults.vim\nsyntax on\n')
part=part.replace("'*test* |help| '+", "'*test* |help| '.").replace("+' `:w` CTRL-X", ".' `:w` CTRL-X")
s=s[:a]+part+s[b:];p.write_text(s)
