from pathlib import Path
s=Path('tests/work/runtime.ex').read_text()
s=s.replace('syntax on', 'call writefile(["before syntax on"], "progress.txt")\nsyntax on\ncall writefile(["after syntax on"], "progress.txt", "a")')
s=s.replace('set syntax=c','set syntax=c\ncall writefile(["after C syntax"], "progress.txt", "a")')
s=s.replace('help quickref','call writefile(["before help"], "progress.txt", "a")\nhelp quickref\ncall writefile(["after help"], "progress.txt", "a")')
Path('tests/work/progress.ex').write_text(s)
