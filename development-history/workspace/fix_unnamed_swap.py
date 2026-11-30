from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text().replace('fname_res = path_with_url(fname) ? gettail(fname) : fname;', 'fname_res = fname != NULL && path_with_url(fname) ? gettail(fname) : fname;');p.write_text(s)
p=r/'tests/check.py';s=p.read_text().replace('def ex(name,commands,filename=None):','def ex(name,commands,filename=None,enable_swap=False):')
s=s.replace("args=['-N','-u','NONE','-i','NONE','-n','-es']", "args=['-N','-u','NONE','-i','NONE'] + ([] if enable_swap else ['-n']) + ['-es']")
marker="(WORK/'input.c').write_bytes"
insert="""ex('swaps',r'''set directory=.
call setline(1,['modified unnamed buffer'])
preserve
let first_swap = swapname(bufnr())
call assert_notequal('',first_swap)
new
call setline(1,['second unnamed buffer'])
preserve
call assert_notequal('',swapname(bufnr()))
call assert_notequal(first_swap,swapname(bufnr()))''',enable_swap=True)

"""
assert marker in s;s=s.replace(marker,insert+marker,1);p.write_text(s)
