from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/upstream_tests.py';s=p.read_text();a=s.index('\ndef setup_short_workdir():')
helper='''
def guest_environment(td):
    # Options expand and save their defaults before vimrc is sourced.
    return dict(os.environ, VIMRUNTIME=winpath(WORK/'runtime'),
                VIM=winpath(WORK),HOME=winpath(td/'XfakeHOME'))

'''
s=s[:a]+helper+s[a:]
s=s.replace('subprocess.Popen(command, cwd=td, stdin=', 'subprocess.Popen(command, cwd=td, env=guest_environment(td), stdin=')
s=s.replace('subprocess.run(command, cwd=td, stdin=', 'subprocess.run(command, cwd=td, env=guest_environment(td), stdin=')
s=s.replace('subprocess.run(command,cwd=TD,stdin=', 'subprocess.run(command,cwd=TD,env=guest_environment(TD),stdin=')
s=s.replace("(OUT/'logs/opt_test-original.vim').read_text().splitlines(True)","(OUT/'logs/opt_test-original.vim').read_bytes().decode('utf-8').splitlines(True)")
p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text();s=s.replace("text=text.replace('timeout: 200', 'timeout: 20000').replace('timeout: 1000', 'timeout: 100000')", "text=text.replace('timeout: 200', 'timeout: 20000').replace('let timeout = 500 *', 'let timeout = 30000 *')")
p.write_text(s)
print('startup environment and non-timeout search budgets fixed')
