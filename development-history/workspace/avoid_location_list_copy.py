from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text();anchor="        elif filename=='test_quickfix.vim':\n"
insert='''            # Count entries without materialising thousands of dictionaries.
            # The original assertion only checks non-emptiness.
            a=text.index('func Test_Multi_LL_Help()');b=text.index('\\nendfunc',a)
            part=text[a:b]
            for number in [1,2]:
                part=part.replace('len(getloclist('+str(number)+'))', "getloclist("+str(number)+", {'size':1}).size")
            text=text[:a]+part+text[b:]
'''
assert anchor in s;s=s.replace(anchor,anchor+insert,1);p.write_text(s)
o=r/'tests/upstream-suite';a=r/'tests/iteration-help-list-copy'
assert o.exists() and not a.exists()
o.rename(a)
(a/'INTERMEDIATE.md').write_text('This full run was interrupted after Test_Multi_LL_Help exhausted 12 MiB while copying 6379 location-list entries to dictionaries. It is NOT a passing run. Logs and completed attempts are retained. The fix uses the size query for the identical nonempty-list assertion; patterns and runtime stay unchanged.\n')
