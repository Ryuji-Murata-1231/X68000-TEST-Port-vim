from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
(p/'tests/help-performance/run_upstream.py').write_bytes(b'''"""Run related upstream tests against an immutable binary snapshot."""
from pathlib import Path
import sys,shutil,hashlib,json
source=Path(__file__).resolve().parents[1]/'upstream_tests.py'
root=source.parents[1]
out=root/'tests/help-performance/upstream-final'
engine=out/'engine';engine.mkdir(parents=True,exist_ok=True)
shutil.copy2(root/'vim.x',engine/'vim.x')
shutil.copy2(root/'tools/run68.exe',engine/'run68.exe')
(out/'manifest.json').write_text(json.dumps(dict(arguments=sys.argv[1:],vim_x_sha256=hashlib.sha256((engine/'vim.x').read_bytes()).hexdigest(),run68_sha256=hashlib.sha256((engine/'run68.exe').read_bytes()).hexdigest(),runtime_sha256={name:hashlib.sha256((root/'runtime'/name).read_bytes()).hexdigest() for name in ['syntax/help.vim','syntax/helpcode.vim','filetype.vim']}),indent=2)+'\\n',encoding='utf-8')
sys.path.insert(0,str(source.parent))
script=source.read_text().replace("OUT = ROOT / 'tests/upstream-suite'", "OUT = ROOT / 'tests/help-performance/upstream-final'")
script=script.replace("VIM_TARGET=ROOT/'vim.x'", "VIM_TARGET=OUT/'engine/vim.x'").replace("RUN68_TARGET=ROOT/'tools/run68.exe'", "RUN68_TARGET=OUT/'engine/run68.exe'")
exec(compile(script,str(source),'exec'),dict(__name__='__main__',__file__=str(source)))
''')
