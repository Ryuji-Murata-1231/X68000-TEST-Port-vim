from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
s=Path('help_optimize.py').read_text()
a=s.index("f=(up/'syntax/help.vim').read_text()")
b=s.index('# Exercise only',a)
section=s[a:b].replace("f=(up/'syntax/help.vim').read_text()", "name='syntax/help.vim'\noriginal=(up/name).read_text()\nf=original")
section=section.replace("(p/'runtime/syntax/help.vim').write_text(f)", "(r/'runtime'/name).write_text(f)\nwith (r/'patches/runtime-x68k.patch').open('a') as out:\n out.write(''.join(difflib.unified_diff(original.splitlines(True),f.splitlines(True),fromfile='upstream/runtime/'+name,tofile='human68k/runtime/'+name)))\nwith (r/'patches/runtime-x68k.patch').open('a') as out:\n out.write(''.join(difflib.unified_diff([], (r/'runtime/syntax/helpcode.vim').read_text().splitlines(True),fromfile='/dev/null',tofile='human68k/runtime/syntax/helpcode.vim')))")
target=p/'prepare_runtime.py'
text=target.read_text()
assert '# Human68k help performance' not in text
target.write_text(text+'\n# Human68k help performance: compact examples and literal-first patterns.\n'+section)
