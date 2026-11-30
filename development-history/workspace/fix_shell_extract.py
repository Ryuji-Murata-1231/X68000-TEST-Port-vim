from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/upstream_tests.py');s=p.read_text()
s=s.replace("cwd=shell_dir,env=bind_env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20,check=True)","cwd=shell_dir,env=bind_env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)")
s=s.replace("(OUT/'logs/shell-extract.console').write_bytes(unpack.stdout)","(OUT/'logs/shell-extract.console').write_bytes(unpack.stdout)\n    if unpack.returncode:\n        raise RuntimeError(unpack.stdout.decode('cp932',errors='replace'))")
p.write_text(s)
