from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');d=r/'build/eval-trace';d.mkdir(exist_ok=True)
s=(r/'build/src/eval.c').read_text();a=s.index('\npattern_match(char_u *pat, char_u *text, int ic)');b=s.index('\n}',a)+2
part=s[a:b]
part=part.replace('    // avoid', '    int trace = STRNCMP(text, "# some comment", 14) == 0;\n    if (trace) {fprintf(stderr,"BEGIN %s\\n",pat);fflush(stderr);}\n    // avoid',1)
part=part.replace('    if (regmatch.regprog != NULL)', '    if (trace) {bt_regprog_T *bp=(bt_regprog_T *)regmatch.regprog; fprintf(stderr,"COMPILED %p engine=%u flags=%u start=%d anchored=%d must=%p len=%d TEXT=%s\\n",(void *)bp,bp->re_engine,bp->re_flags,bp->regstart,bp->reganch,(void *)bp->regmust,bp->regmlen,text);fflush(stderr);}\n    if (regmatch.regprog != NULL)',1)
part=part.replace('\teval_regfree(pat, regmatch.regprog);','\tif (trace) {fprintf(stderr,"EXECUTED %d\\n",matches);fflush(stderr);}\n\teval_regfree(pat, regmatch.regprog);')
part=part.replace('    return matches;', '    if (trace) {fprintf(stderr,"END\\n");fflush(stderr);}\n    return matches;')
(d/'eval.c').write_text(s[:a]+part+s[b:])
flags=['-m68000','-O2','-g','-Wall','-Wextra','-ffunction-sections','-fdata-sections','-I'+str(r/'build/libiconv/include'),'-DHAVE_CONFIG_H','-I'+str(r/'build/src'),'-I'+str(r/'build/src/proto')]
subprocess.run(['m68k-xelf-gcc',*flags,'-c',str(d/'eval.c'),'-o',str(d/'eval.o')],check=True)
names=(r/'build/sources.mk').read_text().split(':=',1)[1].split()
objects=[str(d/'eval.o') if n=='eval' else str(r/'build/obj'/(n+'.o')) for n in names]+[str(r/'build/obj/pathdef.o'),str(r/'build/obj/os_x68k.o')]
subprocess.run(['m68k-xelf-gcc',*flags,'-Wl,--wrap=__divdf3','-Wl,--gc-sections','-o',str(d/'vim.x'),*objects,str(r/'build/libiconv/lib/.libs/libiconv.a'),'-lm'],check=True)
