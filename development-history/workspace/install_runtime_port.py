from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
(r/'prepare_runtime.py').write_text(Path('prepare_runtime_port.txt').read_text())
p=r/'Makefile';s=p.read_text().replace('all: vim.x tools/diff.x','all: vim.x tools/diff.x build/runtime.stamp',1)
s=s.replace('deploy-runtime:\n','build/runtime.stamp: prepare_runtime.py $(UPSTREAM)/runtime/autoload/getscript.vim\n\t$(PYTHON) prepare_runtime.py\ndeploy-runtime: build/runtime.stamp\n',1)
s=s.replace('test: vim.x tools/run68.exe tools/diff.x','test: vim.x tools/run68.exe tools/diff.x build/runtime.stamp',1);p.write_text(s)
p=r/'deploy_runtime.py';s=p.read_text().replace("shutil.copyfile(root/'runtime/filetype.vim',dst/'filetype.vim')", "shutil.copytree(root/'runtime',dst,dirs_exist_ok=True)");p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
s=s.replace("shutil.copy2(ROOT / 'runtime/filetype.vim', WORK / 'runtime/filetype.vim')", "shutil.copytree(ROOT/'runtime',WORK/'runtime',dirs_exist_ok=True)")
needle='    setup_short_workdir()\n    shutil.copy2(ROOT / \'vim.x\', WORK / \'src/vim.x\')'
# Source-copy insertion may have changed the exact lines; insert at setup.
needle='def prepare_helpers():\n    setup_short_workdir()'
s=s.replace(needle,needle+"\n    shutil.copytree(ROOT/'runtime',WORK/'runtime',dirs_exist_ok=True)\n    for source in (UPSTREAM/'src').glob('*.c'):\n        shutil.copy2(source,WORK/'src'/source.name)",1)
p.write_text(s)
