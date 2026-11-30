from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/upstream_tests.py';s=p.read_text()
s=s.replace("'regexpengine': &regexpengine}", "'regexpengine': &regexpengine, 'lines': &lines, 'columns': &columns, 'winminheight': &winminheight, 'winheight': &winheight, 'scrolloff': &scrolloff}",1)
p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text();anchor="        elif filename=='test_window_cmd.vim':\n"
insert='''            # Restore the standard logical screen/options before each
            # independent geometry case. Each case can still change them.
            text += "\\nfunc SetUp()\\n  set columns=80 lines=24 winminheight=1 winminwidth=1 winheight=20 winwidth=20 scrolloff=0 sidescrolloff=0\\n  setlocal nowinfixheight nowinfixwidth noscrollbind nocursorbind\\nendfunc\\n"
'''
assert anchor in s;s=s.replace(anchor,anchor+insert,1);p.write_text(s)
