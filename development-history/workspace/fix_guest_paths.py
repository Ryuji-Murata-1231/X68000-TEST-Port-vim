from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/upstream_tests.py');s=p.read_text()
s=s.replace("'/x','/o','BOUND.X','COMMANDO.x'", "'-x','-o','BOUND.X','COMMANDO.x'")
s=s.replace("(td / 'vimcmd').write_text('../vim.x\\n'", "(td / 'vimcmd').write_text('..\\\\vim.x\\n'")
s=s.replace("winpath(WORK / 'src/xxd.x')", "winpath(WORK / 'src/xxd.x').replace('/',chr(92))")
p.write_text(s)
