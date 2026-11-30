from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/check.py';s=p.read_text();anchor="results.append('version')";code="""
ex('poll',r'''for i in range(2000)
  call assert_equal(0, getchar(0))
endfor
''')
""";assert anchor in s;s=s.replace(anchor,anchor+'\n'+code,1);p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text().replace("['helplang=en', 'helpfile=' .. &helpfile]", "['helplang=' .. &helplang, 'helpfile=' .. &helpfile]");p.write_text(s)
print('poll regression and help filter oracle corrected')
