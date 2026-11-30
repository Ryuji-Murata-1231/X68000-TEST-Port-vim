from pathlib import Path
import shutil
r=Path('/e/X68_DEV/projects/vim')
shutil.copy2('/c/Users/gunda/Documents/ChatGPT/X68000_TEST_vim/diff_x68k.c',r/'diff_x68k.c')
(r/'prepare_diff.py').write_text('''from pathlib import Path
import shutil,subprocess,difflib
r=Path(__file__).resolve().parent
up=(r/'../../sources/vim/src/xdiff').resolve();dst=r/'build/diff/xdiff'
shutil.copytree(up,dst,dirs_exist_ok=True)
p=dst/'xdiff.h';original=p.read_text();s=original
a=s.index('#ifdef VMS');b=s.index('void *xdl_mmfile_first',a)
s=s[:a]+"#include <stdlib.h>\\n#define xdl_malloc malloc\\n#define xdl_calloc calloc\\n#define xdl_free free\\n#define xdl_realloc realloc\\n\\n"+s[b:];p.write_text(s)
(r/'patches/diff-x68k.patch').write_text(''.join(difflib.unified_diff(original.splitlines(True),s.splitlines(True),fromfile='upstream/xdiff.h',tofile='standalone/xdiff.h')))
names=['xdiffi','xemit','xprepare','xutils','xhistogram','xpatience']
subprocess.run(['m68k-xelf-gcc','-m68000','-O2','-g','-Wall','-Wextra','-DHAVE_ATTRIBUTE_UNUSED','-I'+str(dst.parent),str(r/'diff_x68k.c'),*[str(dst/(n+'.c')) for n in names],'-o',str(r/'tools/diff.x')],check=True)
''')
p=r/'Makefile';s=p.read_text().replace('all: vim.x','all: vim.x tools/diff.x')
s=s.replace('run: vim.x tools/run68.exe','tools/diff.x: diff_x68k.c prepare_diff.py\n\t$(PYTHON) prepare_diff.py\nrun: vim.x tools/run68.exe')
s=s.replace('deploy: vim.x','deploy: vim.x tools/diff.x').replace('\tcp vim.x ../../shared/vim.x','\tcp vim.x ../../shared/vim.x\n\tcp tools/diff.x ../../shared/BIN/diff.x')
s=s.replace('test: vim.x tools/run68.exe','test: vim.x tools/run68.exe tools/diff.x');p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text();s=s.replace("    shutil.copy2(ROOT / 'vim.x', WORK / 'src/vim.x')\n    # Human68k", "    shutil.copy2(ROOT / 'vim.x', WORK / 'src/vim.x')\n    shutil.copy2(ROOT / 'tools/diff.x', WORK / 'src/diff.x')\n    # Human68k")
s=s.replace("        \"let $TEST_NO_RETRY='yes'\",", "        \"let $TEST_NO_RETRY='yes'\",\n        \"let $PATH='\"+winpath(WORK/'src')+\"'\",")
p.write_text(s)
