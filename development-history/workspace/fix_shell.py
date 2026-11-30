from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/upstream_tests.py');s=p.read_text()
s=s.replace("    shutil.copy2(ROOT / '../../shared/COMMAND.X', WORK / 'src/command.x')",'''    # Human68k 3.02 COMMAND.X is an overlay container. run68x loads only
    # its stub, which prints a BIND message and exits. Use the official
    # BIND utility to extract its COMMANDO.x member into our build area.
    shell_dir=ROOT/'build/shell'
    shell_dir.mkdir(parents=True,exist_ok=True)
    shutil.copy2(ROOT/'../../shared/COMMAND.X',shell_dir/'BOUND.X')
    (shell_dir/'COMMANDO.x').unlink(missing_ok=True)
    bind_env=dict(os.environ,MSYS2_ARG_CONV_EXCL='*')
    unpack=subprocess.run([str(ROOT/'tools/run68.exe'),winpath(ROOT/'../../shared/BIN/BIND.X'),'/x','/o','BOUND.X','COMMANDO.x'],cwd=shell_dir,env=bind_env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20,check=True)
    (OUT/'logs/shell-extract.console').write_bytes(unpack.stdout)
    shutil.copy2(shell_dir/'COMMANDO.x',WORK/'src/command.x')''')
p.write_text(s)
