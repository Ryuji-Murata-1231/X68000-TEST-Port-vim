from pathlib import Path
import shutil,subprocess,difflib
r=Path(__file__).resolve().parent
up=(r/'../../sources/vim/src/xdiff').resolve();dst=r/'build/diff/xdiff'
shutil.copytree(up,dst,dirs_exist_ok=True)
p=dst/'xdiff.h';original=p.read_text();s=original
a=s.index('#ifdef VMS');b=s.index('void *xdl_mmfile_first',a)
s=s[:a]+"#include <stdlib.h>\n#include <stdbool.h>\n#define xdl_malloc malloc\n#define xdl_calloc calloc\n#define xdl_free free\n#define xdl_realloc realloc\n\n"+s[b:];p.write_text(s)
(r/'patches/diff-x68k.patch').write_text(''.join(difflib.unified_diff(original.splitlines(True),s.splitlines(True),fromfile='upstream/xdiff.h',tofile='standalone/xdiff.h')))
names=['xdiffi','xemit','xprepare','xutils','xhistogram','xpatience']
subprocess.run(['m68k-xelf-gcc','-m68000','-O2','-g','-Wall','-Wextra','-DHAVE_ATTRIBUTE_UNUSED','-I'+str(dst.parent),str(r/'diff_x68k.c'),*[str(dst/(n+'.c')) for n in names],'-o',str(r/'tools/diff.x')],check=True)
