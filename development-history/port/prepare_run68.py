#!/usr/bin/env python3
"""Private run68x host build: implement Human68k zero-byte WRITE truncation."""
import pathlib,shutil,subprocess,re,json,difflib,os
root=pathlib.Path(__file__).resolve().parent
up=(root/'../../sources/run68x-vim-reference').resolve()
dst=root/'build'/'run68x'
dst.mkdir(parents=True,exist_ok=True)
shutil.copytree(up/'src',dst/'src',dirs_exist_ok=True)
p=dst/'src'/'doscall.c'
s=p.read_text(encoding="utf-8")
needle='  if (len == 0) return 0;'
start=s.index('static Long Write(short hdl, Long buf, Long len) {')
idx=s.index(needle,start)
replacement='''  if (len == 0) {
#ifdef _WIN32
    return SetEndOfFile(finfo[hdl].host.handle) ? 0 : -19;
#else
    FILE *fp = finfo[hdl].host.fp;
    if (fflush(fp) != 0) return -19;
    return ftruncate(fileno(fp), ftell(fp)) == 0 ? 0 : -19;
#endif
  }'''
s=s[:idx]+s[idx:].replace(needle,replacement,1)
p.write_text(s,encoding="utf-8")
# Reuse the official CMake source list, with the Windows-specific sources.
cm=(up/'CMakeLists.txt').read_text(encoding="utf-8")
names=re.findall(r'^\s+(src/[\w-]+\.c)',cm,re.M)
cmd=[str((root/'../../tools/msys64/mingw64/bin/gcc.exe').resolve()),'-std=gnu11','-O2','-funsigned-char','-finput-charset=UTF-8','-fexec-charset=CP932','-Wno-incompatible-pointer-types',*[str(dst/n) for n in names],'-lshlwapi','-lm','-static-libgcc','-o',str(root/'tools'/'run68.exe')]
(root/'tools').mkdir(exist_ok=True)
subprocess.run(cmd,check=True)
commit=subprocess.check_output([str((root/'../../tools/msys64/usr/bin/git.exe').resolve()),'-C',str(up),'rev-parse','HEAD'],text=True).strip()
(root/'tools'/'run68-source.json').write_text(json.dumps({'repository':'https://github.com/kg68k/run68x','commit':commit,'change':'DOS WRITE length=0 truncates at current offset','license':'GPL-2.0-or-later'},indent=2)+'\n')
(root/'tools'/'run68-truncate.patch').write_text(''.join(difflib.unified_diff((up/'src/doscall.c').read_text(encoding='utf-8').splitlines(True),s.splitlines(True),fromfile='a/src/doscall.c',tofile='b/src/doscall.c')))
shutil.copyfile(up/'LICENCE',root/'tools'/'run68-LICENCE')
