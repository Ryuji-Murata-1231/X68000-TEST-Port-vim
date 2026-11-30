from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text().replace("text.index('endfunc',a)","text.index('\\nendfunc',a)");p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
s=s.replace("        \"let &directory='\" + winpath(td.parent/'swap') + \"'\",", "        \"let g:x68_swap_dir='\" + winpath(td.parent/'swap') + \"'\",\n        'let &directory=g:x68_swap_dir',")
s=s.replace("'func RunTheTest(test)\\n  call writefile", "'func RunTheTest(test)\\n  let &directory=g:x68_swap_dir\\n  call writefile")
p.write_text(s)
p=r/'prepare.py';s=p.read_text()
s=s.replace('    {K_BS, "\\010"}, {K_DEL, "\\177"},', '    {K_BS, "\\010"}, {K_DEL, "\\177"}, {K_S_TAB, "\\033[Z"},')
marker="put(src/'memline.c',f)"
insert="""a=f.index('\\nmakeswapname('); b=f.index('\\n}',a)+2
part=f[a:b].replace('    char_u\\t*fname_res = fname;', '    char_u\\t*fname_res = path_with_url(fname) ? gettail(fname) : fname;')
f=f[:a]+part+f[b:]
a=f.index('\\nget_file_in_dir('); b=f.index('\\n}',a)+2
part=f[a:b].replace('#ifdef MSWIN','#if defined(MSWIN) || defined(X68K)')
part=part.replace("if (*t == ':')", "if (*t == ':' || (X68K && (*t < 32 || vim_strchr((char_u *)\\\"*?<>|\\\",*t)!=NULL)))")
f=f[:a]+part+f[b:]
"""
assert marker in s;s=s.replace(marker,insert+marker,1);p.write_text(s)
