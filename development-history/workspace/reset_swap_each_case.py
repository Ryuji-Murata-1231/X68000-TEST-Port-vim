from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/upstream_tests.py');s=p.read_text()
old='"func RunTheTest(test)\\n  call writefile'
new='"func RunTheTest(test)\\n  let &directory=g:x68_swap_dir\\n  call writefile'
assert old in s;s=s.replace(old,new,1);p.write_text(s)
