from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/platform_adapt.py');s=p.read_text()
a=s.index("        elif filename=='test_fnamemodify.vim':")
b=s.index("        elif filename=='test_cpoptions.vim':",a)
s=s[:a]+Path('fnamemodify_adapt.txt').read_text()+s[b:]
s=s.replace('# COMMAND supports %VAR%, but there is no Unix env/grep or Windows','# Inspect environment inheritance through native SET: Unix env/grep and').replace('# findstr. Inspect the native SET output with the same assertion.','# Windows findstr and percent expansion are not COMMAND.X /c syntax.')
compile(s,str(p),'exec');p.write_text(s)
