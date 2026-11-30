from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text();a=s.index("        if filename=='test_writefile.vim':");b=s.index("        elif filename=='test_buffer.vim':",a)
part=s[a:b];start=part.index('            text=text.replace(');end=part.index('\n',start)
part=part[:start]+"            text=text.replace('Xwfcfile','Xwfcfil').replace('Xwf2file_conversion_err','Xwf2con')"+part[end:]
s=s[:a]+part+s[b:];p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text();s=s.replace("'event': 'begin', 'test': a:test}", "'event': 'begin', 'test': a:test, 'encoding': &encoding, 'regexpengine': &regexpengine}")
s=s.replace('g:testname ==# "test_filetype.vim" ? 3600000 : 600000', 'g:testname ==# "test_filetype.vim" || a:test =~# "^Test_spelldump" ? 3600000 : 600000')
# Dictionary expansion can page a large word list to swap on a slow 68000.
# This is a bounded execution allowance, never an OS skip or successful retry.
s=s.replace("def invoke(name, timeout, attempt, skip, td):", "def invoke(name, timeout, attempt, skip, td):\n    if name=='test_spell': timeout=max(timeout,3600)")
p.write_text(s)
print('full rerun prerequisites updated')
