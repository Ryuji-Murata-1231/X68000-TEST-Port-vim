from pathlib import Path
import subprocess,re
r=Path('/e/X68_DEV/projects/vim');d=r/'build/no-cache';d.mkdir(exist_ok=True)
s=(r/'build/src/eval.c').read_text()
a=s.index('\neval_regcomp(char_u *pat)');b=s.index('\n}',a)+2
s=s[:a]+s[a:b].replace('{','{\n    return vim_regcomp(pat, RE_MAGIC + RE_STRING);\n#if 0',1)[:-1]+'#endif\n}'+s[b:]
a=s.index('\neval_regfree(char_u *pat, regprog_T *prog)');b=s.index('\n}',a)+2
s=s[:a]+s[a:b].replace('{','{\n    vim_regfree(prog);\n    return;\n#if 0',1)[:-1]+'#endif\n}'+s[b:]
(d/'eval.c').write_text(s)
flags=['-m68000','-O2','-g','-Wall','-Wextra','-ffunction-sections','-fdata-sections','-I'+str(r/'build/libiconv/include'),'-DHAVE_CONFIG_H','-I'+str(r/'build/src'),'-I'+str(r/'build/src/proto')]
subprocess.run(['m68k-xelf-gcc',*flags,'-c',str(d/'eval.c'),'-o',str(d/'eval.o')],check=True)
names=(r/'build/sources.mk').read_text().split(':=',1)[1].split()
objects=[str(d/'eval.o') if n=='eval' else str(r/'build/obj'/(n+'.o')) for n in names]
objects += [str(r/'build/obj/pathdef.o'),str(r/'build/obj/os_x68k.o')]
subprocess.run(['m68k-xelf-gcc',*flags,'-Wl,--wrap=__divdf3','-Wl,--gc-sections','-o',str(d/'vim.x'),*objects,str(r/'build/libiconv/lib/.libs/libiconv.a'),'-lm'],check=True)
