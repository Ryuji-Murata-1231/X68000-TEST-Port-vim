from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/upstream_tests.py';s=p.read_text()
needle="TD = WORK / 'src/testdir'"
insert=needle+"\nVIM_TARGET=ROOT/'vim.x'\nRUN68_TARGET=ROOT/'tools/run68.exe'\n"
assert needle in s;s=s.replace(needle,insert,1)
s=s.replace("str(ROOT / 'tools/run68.exe')",'str(RUN68_TARGET)').replace("str(ROOT/'tools/run68.exe')",'str(RUN68_TARGET)')
s=s.replace("str(ROOT / 'vim.x')",'str(VIM_TARGET)').replace("str(ROOT/'vim.x')",'str(VIM_TARGET)')
s=s.replace("shutil.copy2(ROOT / 'vim.x',",'shutil.copy2(VIM_TARGET,')
s=s.replace("(ROOT/'vim.x').read_bytes()",'VIM_TARGET.read_bytes()').replace("(ROOT/'tools/run68.exe').read_bytes()",'RUN68_TARGET.read_bytes()')
needle="    args = parser.parse_args()"
insert=needle+'''
    if args.all:
        snapshot=ROOT/'build/testrun'
        snapshot.mkdir(exist_ok=True)
        shutil.copy2(VIM_TARGET,snapshot/'vim.x')
        shutil.copy2(RUN68_TARGET,snapshot/'run68.exe')
        ini=ROOT/'tools/run68.ini'
        if ini.exists(): shutil.copy2(ini,snapshot/'run68.ini')
        VIM_TARGET=snapshot/'vim.x'
        RUN68_TARGET=snapshot/'run68.exe'
'''
assert needle in s;s=s.replace(needle,insert,1)
compile(s,str(p),'exec');p.write_text(s)
p=r/'Makefile';s=p.read_text().replace('TEST_JOBS ?= 4','TEST_JOBS ?= 8',1);p.write_text(s)
p=r/'README.md';s=p.read_text().replace('TEST_JOBS（既定4）','TEST_JOBS（既定8）');p.write_text(s)
