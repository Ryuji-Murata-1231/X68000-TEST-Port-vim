from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/upstream_tests.py';s=p.read_text();old="def prepare_helpers():\n    setup_short_workdir()";new="""def prepare_helpers():
    global RUN68_TARGET
    setup_short_workdir()
    # run68x deliberately obtains the initial guest environment from INI,
    # not from the Windows process environment. Give each run its own copy.
    engine=OUT/'engine/run68.exe'
    engine.parent.mkdir(parents=True,exist_ok=True)
    if RUN68_TARGET.resolve()!=engine.resolve():
        shutil.copy2(RUN68_TARGET,engine)
        RUN68_TARGET=engine
    environment='[environment]\\nVIMRUNTIME='+winpath(WORK/'runtime')+'\\nVIM='+winpath(WORK)+'\\nHOME='+winpath(TD/'XfakeHOME')+'\\nTEMP='+winpath(WORK)+'\\n'
    engine.with_suffix('.ini').write_text(environment,encoding='ascii')""";assert old in s;s=s.replace(old,new);p.write_text(s)
print('per-run initial guest INI configured')
