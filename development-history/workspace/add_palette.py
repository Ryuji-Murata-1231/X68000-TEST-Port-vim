from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/prepare.py');s=p.read_text()
needle=r'    {(int)KS_MS, "y"}, {(int)KS_LE, "\b"},'
assert needle in s
s=s.replace(needle,needle+'\n'+r'    {(int)KS_CCO, "8"}, {(int)KS_CAF, "\033[3%dm"},'+'\n'+r'    {(int)KS_CAB, "\033[4%dm"}, {(int)KS_OP, "\033[0m"},')
p.write_text(s)
