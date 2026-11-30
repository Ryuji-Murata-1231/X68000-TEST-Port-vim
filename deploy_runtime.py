"""Copy the pinned upstream runtime to the Human68k shared drive."""
import pathlib,shutil
root=pathlib.Path(__file__).resolve().parent
src=(root/'../../sources/vim/runtime').resolve()
dst=(root/'../../shared/VIM').resolve()
if not src.is_dir(): raise SystemExit('Upstream Vim runtime is missing')
if dst.parent != (root/'../../shared').resolve(): raise SystemExit('Invalid deployment path')
shutil.copytree(src,dst,dirs_exist_ok=True)
shutil.copytree(root/'runtime',dst,dirs_exist_ok=True)
print('Runtime deployed to '+str(dst))
print('Human68k: SET VIMRUNTIME=A:\\VIM')
