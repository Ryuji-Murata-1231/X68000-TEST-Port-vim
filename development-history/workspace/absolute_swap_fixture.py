from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/upstream_tests.py');s=p.read_text()
s=s.replace("        'set directory=./Xswp',", "        \"let &directory='\" + winpath(td.parent/'swap') + \"'\",")
s=s.replace("    (td/'Xswp').mkdir(exist_ok=True)", "    (td.parent/'swap').mkdir(exist_ok=True)")
# Include the private swap directory when cleaning up an interrupted process.
s=s.replace("    for path in td.glob('*.sw?'):\n", "    for path in [*td.glob('*.sw?'),*(td.parent/'swap').glob('*.sw?')]:\n")
s=s.replace("            if path.parent.resolve()!=td.resolve() or not td.resolve().is_relative_to(WORK.resolve()):", "            if path.parent.resolve() not in {td.resolve(),(td.parent/'swap').resolve()} or not path.resolve().is_relative_to(WORK.resolve()):")
p.write_text(s)
