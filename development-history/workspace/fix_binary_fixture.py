from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/upstream_tests.py');s=p.read_text()
s=s.replace("original=(UPSTREAM/'src/testdir/test_writefile.vim').read_text()", "original=(UPSTREAM/'src/testdir/test_writefile.vim').read_bytes().decode('latin1')")
s=s.replace('    test.write_text(adapted)',"    test.write_bytes(adapted.encode('latin1'))")
p.write_text(s)
