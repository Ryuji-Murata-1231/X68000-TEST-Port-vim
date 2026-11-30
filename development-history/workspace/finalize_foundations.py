from pathlib import Path
r=Path('E:/X68_DEV/projects/vim'); up=r/'../../sources/vim'
for name in ['ex_docmd.c','main.c','alloc.c']:
    (r/'build/src'/name).write_bytes((up/'src'/name).read_bytes())
p=r/'os_x68k.c';s=p.read_text()
s=s.replace('int _stack_size = 256 * 1024;', 'int _stack_size = 1024 * 1024;')
a=s.index('    extern char *_PSTA, *_HSTA, *_HMAX;')
b=s.index('    exiting=TRUE;',a)
s=s[:a]+s[b:];p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
s=s.replace('def prepare_helpers():\n', "def prepare_helpers():\n    shutil.copy2(ROOT / 'vim.x', WORK / 'src/vim.x')\n")
s=s.replace("'-i','NONE','-es','-S','portgen.vim'", "'-i','NONE','-n','-es','-S','portgen.vim'")
s=s.replace('stderr=subprocess.STDOUT,timeout=45)', 'stderr=subprocess.STDOUT,timeout=300)')
s=s.replace("td = WORK / 'src' / ('testdir' + str(number)) if copy else TD", "td = WORK / ('src' + str(number)) / 'testdir' if copy else TD")
s=s.replace("    if copy:\n        shutil.copytree", "    if copy:\n        td.parent.mkdir(parents=True,exist_ok=True)\n        for file in (WORK/'src').iterdir():\n            if file.is_file():\n                shutil.copy2(file,td.parent/file.name)\n        shutil.copytree")
needle='    for name in names:\n        if re.fullmatch'
assert needle in s
s=s.replace(needle,'''    for name in names:
        # Upstream assumes a fresh test directory. Restore tracked X fixtures
        # and remove only generated X names inside this validated worker root.
        for path in td.glob('X*'):
            if path.parent.resolve() != td.resolve() or not td.resolve().is_relative_to(WORK.resolve()):
                raise RuntimeError('Unsafe fixture path: '+str(path))
            if path.is_dir():
                shutil.rmtree(path)
            else:
                path.unlink()
        for path in (UPSTREAM/'src/testdir').glob('X*'):
            if path.is_dir():
                shutil.copytree(path,td/path.name)
            else:
                shutil.copy2(path,td/path.name)
        if re.fullmatch''')
p.write_text(s)
