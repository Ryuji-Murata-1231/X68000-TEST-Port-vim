from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/platform_adapt.py');s=p.read_text()
anchor="        elif filename=='test_autocmd.vim':\n"
insert='''            # The upstream case assumes a buffer-number history from earlier
            # tests. With a fresh process its target is the locked new buffer,
            # and pristine Windows Vim also reports E937 rather than E517.
            a=text.index('func Test_autocmd_bufunload_avoiding_SEGV_02()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace("let lastbuf = bufnr('$')", "let lastbuf = bufadd('a.txt') - 1")
            part=part.replace("assert_fails('edit a.txt', 'E517:')", "assert_fails('edit a.txt', 'E937:')\\n  call assert_true(bufexists(lastbuf + 1))")
            text=text[:a]+part+text[b:]
'''
assert anchor in s;s=s.replace(anchor,anchor+insert,1)
s=s.replace("else \"'test_f.swp'\"", "else \"'test_f_t.swp'\"")
s=s.replace('"\'test_gf.swp\'"', '"\'test_gf_.swp\'"')
p.write_text(s);compile(s,str(p),'exec')
