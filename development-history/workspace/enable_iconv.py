from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'config.h';s=p.read_text().replace('#define HAVE_GETTIMEOFDAY 1','#define HAVE_GETTIMEOFDAY 1\n#define HAVE_ICONV_H 1\n#define HAVE_ICONV 1\n#define ICONV_CONST');p.write_text(s)
p=r/'Makefile';s=p.read_text()
s=s.replace('CPPFLAGS := -DHAVE_CONFIG_H', 'CPPFLAGS := -Ibuild/libiconv/include -DHAVE_CONFIG_H')
s=s.replace('LDLIBS := -lm','LDLIBS := build/libiconv/lib/.libs/libiconv.a -lm')
s=s.replace('vim.x: $(OBJECTS)','build/libiconv/lib/.libs/libiconv.a: prepare_iconv.py\n\t$(PYTHON) prepare_iconv.py\nvim.x: $(OBJECTS) build/libiconv/lib/.libs/libiconv.a')
s=s.replace('build/obj/%.o: build/src/%.c build/sources.mk','build/obj/%.o: build/src/%.c build/sources.mk build/libiconv/lib/.libs/libiconv.a')
p.write_text(s)
(r/'prepare_iconv.py').write_text('''#!/usr/bin/env python3
"""Build GNU libiconv for MC68000/Newlib; only the target library is needed."""
from pathlib import Path
import subprocess,os,json,hashlib,shutil
r=Path(__file__).resolve().parent
source=(r/'../../sources/libiconv-1.19.1').resolve()
build=r/'build/libiconv'
archive=(r/'../../downloads/libiconv-1.19.1.tar.gz').resolve()
if not source.exists():
    raise SystemExit('Missing pinned source: '+str(source))
build.mkdir(parents=True,exist_ok=True)
env=dict(os.environ,CC='m68k-xelf-gcc',AR='m68k-xelf-ar',RANLIB='m68k-xelf-ranlib',NM='m68k-xelf-nm',STRIP='m68k-xelf-strip',OBJDUMP='m68k-xelf-objdump',CFLAGS='-m68000 -Os -g -ffunction-sections -fdata-sections')
if not (build/'config.h').exists():
    subprocess.run([str(source/'configure'),'--host=m68k-elf','--build=x86_64-pc-msys','--disable-shared','--enable-static','--disable-nls'],cwd=build,env=env,check=True)
subprocess.run(['make','-C','lib','-j6'],cwd=build,env=env,check=True)
(r/'LIBICONV.json').write_text(json.dumps({'version':'1.19.1','url':'https://ftp.gnu.org/gnu/libiconv/libiconv-1.19.1.tar.gz','sha256':hashlib.sha256(archive.read_bytes()).hexdigest(),'license':'LGPL-2.1-or-later','source':str(source),'library':'build/libiconv/lib/.libs/libiconv.a'},indent=2)+'\\n')
(r/'licenses').mkdir(exist_ok=True)
shutil.copy2(source/'COPYING.LIB',r/'licenses/libiconv-COPYING.LIB')
''')
