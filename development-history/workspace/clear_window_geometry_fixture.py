from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/platform_adapt.py');s=p.read_text()
anchor="        elif filename=='test_window_cmd.vim':\n"
insert='''            # The geometry loop does not use entries from earlier helpgrep
            # tests. Release those lists before repeatedly opening copen.
            text=text.replace('func Test_splitkeep_options()\\n', "func Test_splitkeep_options()\\n  call setqflist([], 'f')\\n",1)
'''
assert anchor in s;s=s.replace(anchor,anchor+insert,1);p.write_text(s)
