from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');d=r/'build/os-probe';d.mkdir(exist_ok=True)
s=(r/'os_x68k.c').read_text()
a=s.index('\nvoid mch_breakcheck(');b=s.index('\n}',a)+2
s=s[:a]+'\nvoid mch_breakcheck(int force UNUSED) { }'+s[b:]
s=s.replace('int mch_char_avail(void) { return wait_chars(0, NULL, FALSE); }','int mch_char_avail(void) { return FALSE; }')
(d/'os_x68k.c').write_text(s)
flags=['-m68000','-O2','-g','-Wall','-Wextra','-ffunction-sections','-fdata-sections','-I'+str(r/'build/libiconv/include'),'-DHAVE_CONFIG_H','-I'+str(r/'build/src'),'-I'+str(r/'build/src/proto')]
subprocess.run(['m68k-xelf-gcc',*flags,'-c',str(d/'os_x68k.c'),'-o',str(d/'os_x68k.o')],check=True)
names=(r/'build/sources.mk').read_text().split(':=',1)[1].split()
objects=[str(r/'build/obj'/(n+'.o')) for n in names]+[str(r/'build/obj/pathdef.o'),str(d/'os_x68k.o')]
subprocess.run(['m68k-xelf-gcc',*flags,'-Wl,--wrap=__divdf3','-Wl,--gc-sections','-o',str(d/'vim.x'),*objects,str(r/'build/libiconv/lib/.libs/libiconv.a'),'-lm'],check=True)
