from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/platform_adapt.py');s=p.read_text()
needle="            text=text.replace('XnwindowsSwapExists','XnwinSwap')"
assert needle in s
s=s.replace(needle,needle+'''
            # These tests deliberately share a swap with a child that sets
            # directory=.; keep parent and child in the same location.
            text=re.sub(r'^(func Test_[^\\n(]*SwapExists[^\\n(]*\\([^\\n]*\\)\\n)',
                lambda m:m.group(1)+"  let x68_saved_directory=&directory\\n  defer execute('let &directory = ' .. string(x68_saved_directory))\\n  set directory=.\\n",text,flags=re.M)
''')
p.write_text(s)
