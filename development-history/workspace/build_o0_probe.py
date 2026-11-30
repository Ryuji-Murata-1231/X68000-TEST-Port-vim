from pathlib import Path
import subprocess,sys
r=Path('/e/X68_DEV/projects/vim');d=r/'build/o0-probe';d.mkdir(exist_ok=True)
selected=sys.argv[1:] or ['eval','regexp','vim9execute']
flags=['-m68000','-O0','-g','-Wall','-Wextra','-ffunction-sections','-fdata-sections','-I'+str(r/'build/libiconv/include'),'-DHAVE_CONFIG_H','-I'+str(r/'build/src'),'-I'+str(r/'build/src/proto')]
for name in selected:
 subprocess.run(['m68k-xelf-gcc',*flags,'-c',str(r/'build/src'/(name+'.c')),'-o',str(d/(name+'.o'))],check=True)
names=(r/'build/sources.mk').read_text().split(':=',1)[1].split()
objects=[str(d/(n+'.o')) if n in selected else str(r/'build/obj'/(n+'.o')) for n in names]
objects += [str(r/'build/obj/pathdef.o'),str(r/'build/obj/os_x68k.o')]
subprocess.run(['m68k-xelf-gcc','-m68000','-Wl,--wrap=__divdf3','-Wl,--gc-sections','-o',str(d/'vim.x'),*objects,str(r/'build/libiconv/lib/.libs/libiconv.a'),'-lm'],check=True)
