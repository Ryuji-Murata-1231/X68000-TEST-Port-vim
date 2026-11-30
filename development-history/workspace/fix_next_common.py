from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'config.h';s=p.read_text();s=s.replace('#define HAVE_SETENV 1','#define HAVE_SETENV 1\n#define HAVE_UNSETENV 1');p.write_text(s)
p=r/'os_x68k.c';s=p.read_text()
s=s.replace('    char name[256], args[256], *environment;', '    char name[MAXPATHL + 256], args[256], *environment;')
s=s.replace('    if (vim_snprintf(name,sizeof name,', '    /* The 255-byte tail excludes the executable pathname. */\n    if (cmd && STRLEN(cmd) + STRLEN(p_shcf) + 1 > 255) {\n        emsg("Human68k command line exceeds 255 bytes"); return -1;\n    }\n    if (vim_snprintf(name,sizeof name,')
s=s.replace('    char_u *copy=vim_strsave(p), *q;', '    char_u *copy, *q;\n    /* No Human68k filename can contain this literal component. Avoid\n     * compiling an unbounded regexp just to establish that fact. */\n    if (STRLEN(p)>MAXPATHL && !mch_has_exp_wildcard(p)) return 0;\n    copy=vim_strsave(p);')
s+='''
/* GCC's m68k soft-float division loses the sign when a finite numerator
 * is divided by infinity (also reproduced outside Vim). Keep IEEE-754
 * signed zero at this compiler-runtime boundary. */
extern double __real___divdf3(double, double);
double __wrap___divdf3(double numerator, double denominator)
{
    union { double d; uint32_t bits[2]; } a={numerator},b={denominator},result;
    result.d=__real___divdf3(numerator,denominator);
    if ((result.bits[0]&0x7fffffffU)==0 && result.bits[1]==0)
        result.bits[0]=(a.bits[0]^b.bits[0])&0x80000000U;
    return result.d;
}
'''
p.write_text(s)
p=r/'Makefile';s=p.read_text().replace('LDFLAGS := ', 'LDFLAGS := -Wl,--wrap=__divdf3 ')
s=s.replace('build/obj/pathdef.o: build/src/auto/pathdef.c build/sources.mk','build/obj/pathdef.o: build/src/auto/pathdef.c build/sources.mk build/libiconv/lib/.libs/libiconv.a')
s=s.replace('build/obj/os_x68k.o: os_x68k.c build/sources.mk','build/obj/os_x68k.o: os_x68k.c build/sources.mk build/libiconv/lib/.libs/libiconv.a');p.write_text(s)
p=r/'prepare.py';s=p.read_text();marker="f=(up/'src/locale.c').read_text()"
s=s.replace(marker,"""f=(up/'src/ex_docmd.c').read_text()
a=f.index('\\nex_cd('); b=f.index('\\n}',a)+2
part=f[a:b].replace('#if !defined(UNIX) && !defined(VMS)', '#if (!defined(UNIX) && !defined(VMS)) || defined(X68K)')
f=f[:a]+part+f[b:]
put(src/'ex_docmd.c',f)
"""+marker,1)
s=s.replace("changed=['locale.c'", "changed=['ex_docmd.c','locale.c'")
p.write_text(s)
