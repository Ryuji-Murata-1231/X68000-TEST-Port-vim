import pathlib, shutil
root=pathlib.Path(__file__).resolve().parent
target=(root/'build').resolve()
if target.parent != root or target.name != 'build':
    raise SystemExit('Refusing to remove a directory outside this project')
if target.exists(): shutil.rmtree(target)
for name in ('vim.x','vim.x.elf'):
    (root/name).unlink(missing_ok=True)
