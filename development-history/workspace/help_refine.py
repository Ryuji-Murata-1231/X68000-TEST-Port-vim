from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
t=p/'prepare_runtime.py';s=t.read_text()
# Only the original N rules, not the boundary assertions in Note rules.
s=s.replace("f=f.replace('{s:start_word}N', r'N\\%({s:start_word}N\\)\\@1<=')", "")
needle="old='exec $"
pos=s.index(needle,s.index('# Human68k help performance'))
s=s[:pos]+"f=f.replace('{s:start_word}N', r'N\\%({s:start_word}N\\)\\@1<=')\n"+s[pos:]
pos=s.index("(r/'runtime'/name).write_text(f)",s.index('# Human68k help performance'))
extra=r'''
# Split URL alternatives so each regexp begins with its required literal.
url=next(line for line in f.splitlines() if line.startswith('syn match helpURL '))
tail=r'''+'"""'+r'''[^'" \t<>{}]\+[a-zA-Z0-9/]'''+'"""'+r'''
urls=['https\\=://','ftp://','gopher://','mailto:','file:','news:']
urls += [prefix+r'[a-z0-9_-]*\.[a-z0-9._-]\+\.' for prefix in ['www','web','w3']]
f=f.replace(url, '\n'.join('syn match helpURL `\\<'+prefix+tail+'`' for prefix in urls))
# Preserve the escaped-link exclusion, but scan directly for a bar first.
f=f.replace(r'\\\@<!|', r'|\%(\\|\)\@2<!')
'''
s=s[:pos]+extra+s[pos:];t.write_text(s)
import subprocess
subprocess.run(['E:/X68_DEV/tools/msys64/mingw64/bin/python.exe',str(t)],check=True)
