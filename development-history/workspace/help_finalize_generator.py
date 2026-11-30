from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
t=p/'prepare_runtime.py';s=t.read_text().replace('.read_text()', ".read_text(encoding='utf-8')").replace(".open('a')", ".open('a',encoding='utf-8',newline='\\n')")
s=s.replace("tofile='human68k/runtime/'+name)))\n# HTML", "tofile='human68k/runtime/'+name)),encoding='utf-8',newline='\\n')\n# HTML") if False else s
# The original patch writer was positional; give it the same explicit format.
needle="tofile='human68k/runtime/'+name)))\n"
first=s.index("(r/'patches/runtime-x68k.patch').write_text(")
end=s.index('\n',first)
line=s[first:end]
if 'encoding=' not in line:s=s[:first]+line[:-1]+",encoding='utf-8',newline='\\n')"+s[end:]
t.write_bytes(s.encode('utf-8'))
