from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text()
old="f=f.replace('{\"iconv\",', '{\"human68k\",\\n#ifdef X68K\\n        1\\n#else\\n        0\\n#endif\\n        },\\n        {\"iconv\",', 1)"
new="f=f.replace('{\"iconv\",\\n', '{\"human68k\",\\n#ifdef X68K\\n        1\\n#else\\n        0\\n#endif\\n        },\\n        {\"iconv\",\\n', 1)"
assert old in s;s=s.replace(old,new,1);p.write_text(s)
p=r/'os_x68k.c';s=p.read_text()
s=s.replace('#include <sys/time.h>','#include <sys/time.h>\n#include <malloc.h>',1)
s=s.replace('    char **entry,*block,*out;','    char **entry,*block,*out;\n    const char *path=getenv("PATH");\n    if (path) size+=strlen(path)+6;',1)
s=s.replace('        if (**entry==0) continue;','        if (**entry==0 || (path && strncmp(*entry,"path=",5)==0)) continue;',1)
s=s.replace('    return block;\n}', '''    /* COMMAND.X and Human68k EXEC search the case-sensitive "path".
     * Keep Vim's conventional PATH authoritative after :let $PATH=... . */
    if (path) { memcpy(out,"path=",5); strcpy(out+5,path); }
    return block;
}''',1)
s=s.replace('void mch_init(void)\n{','void mch_init(void)\n{\n    if (getenv("PATH")==NULL && getenv("path")!=NULL)\n        setenv("PATH",getenv("path"),1);',1)
s=s.replace('    const char *entry=getenv("PATH");','    const char *entry=getenv("PATH");\n    if (!entry) entry=getenv("path");',1)
s=s.replace('    rc=_dos_exec2(0,name,args,environment);','    malloc_trim(0);\n    rc=_dos_exec2(0,name,args,environment);',1)
# libx68k sbrk extends its DOS block but does not shrink it on negative calls.
# Newlib malloc_trim needs both directions to return top-of-heap free pages.
s+='''
/* Newlib's heap follows the fixed startup stack. Return unused tail pages
 * before synchronous EXEC so the child can use physical main memory. */
void *sbrk(ptrdiff_t increment)
{
    extern char *_HSTA,*_HEND,*_HMAX,*_PSP;
    static char *current;
    char *previous,*next,*boundary;
    if (!current) current=_HSTA;
    previous=current;
    if ((increment>0 && (size_t)increment>(size_t)(_HMAX-current))
            || (increment<0 && (size_t)(-(increment+1))+1>(size_t)(current-_HSTA))) {
        errno=ENOMEM; return (void *)-1;
    }
    next=current+increment;
    boundary=(char *)(((uintptr_t)next+0x3fff)&~(uintptr_t)0x3fff);
    if (next>_HEND || (increment<0 && boundary<_HEND)) {
        if (!_PSP || boundary>_HMAX
                || _dos_setblock(_PSP,(uintptr_t)boundary-(uintptr_t)_PSP)<0) {
            errno=ENOMEM; return (void *)-1;
        }
        _HEND=boundary;
    }
    current=next;
    return previous;
}
'''
p.write_text(s)
p=r/'tests/check.py';s=p.read_text().replace("ex('edit',r'''call assert_equal('cp932', &encoding)","ex('edit',r'''call assert_equal(1, has('human68k'))\ncall assert_equal(0, has('unix'))\ncall assert_equal('cp932', &encoding)")
p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text().replace("{'unix':has('unix')","{'human68k':has('human68k'),'unix':has('unix')",1);p.write_text(s)
