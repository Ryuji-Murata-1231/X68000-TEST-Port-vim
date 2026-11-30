from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'os_x68k.c';s=p.read_text()
pos=s.index('static int saved_break')
s=s[:pos]+'''FILE *x68_fopen(const char *name, const char *mode)
{
    char binary_mode[8];
    size_t len=strlen(mode);
    if (len+2>sizeof binary_mode) { errno=EINVAL; return NULL; }
    strcpy(binary_mode,mode);
    if (!strchr(mode,'b')) { binary_mode[len]='b'; binary_mode[len+1]=0; }
    return fopen(name,binary_mode);
}
static char *shell_environment(void)
{
    extern char **environ;
    size_t size=sizeof(long)+1024;
    char **entry,*block,*out;
    for (entry=environ; *entry; ++entry) size+=strlen(*entry)+1;
    if (size>65536) { emsg("Human68k environment exceeds 64 KiB"); return NULL; }
    block=(char *)alloc_clear(size);
    if (block==NULL) return NULL;
    *(long *)block=size;
    out=block+sizeof(long);
    for (entry=environ; *entry; ++entry) {
        size_t len=strlen(*entry)+1;
        memcpy(out,*entry,len); out+=len;
    }
    return block;
}
''' + s[pos:]
s=s.replace('    char name[256], args[256];', '    char name[256], args[256], *environment;')
s=s.replace('    rc=_dos_exec2(2,name,args,0);', '    environment=shell_environment();\n    if (environment==NULL) return -1;\n    rc=_dos_exec2(2,name,args,environment);')
s=s.replace('        return -1;\n    }\n    settmode(TMODE_COOK);', '        vim_free(environment);\n        return -1;\n    }\n    settmode(TMODE_COOK);')
s=s.replace('    rc=_dos_exec2(0,name,args,0);','    rc=_dos_exec2(0,name,args,environment);\n    vim_free(environment);')
p.write_text(s)
p=r/'os_x68k.h';s=p.read_text()+'\nFILE *x68_fopen(const char *name, const char *mode);\n';p.write_text(s)
p=r/'prepare.py';s=p.read_text()
needle="put(src/'vim.h',v)"
replacement="""v=v.replace('# define mch_open(n, m, p)\\topen((n), (m), (p))', '# define mch_open(n, m, p) open((n), (m)|O_BINARY, (p))')
v=v.replace('# define mch_fopen(n, p)\\tfopen((n), (p))', '# define mch_fopen(n, p) x68_fopen((n), (p))')
"""
assert needle in s;s=s.replace(needle,replacement+needle);p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
needle="    start = time.monotonic()\n    try:\n        proc = subprocess.run(command, cwd=td"
replacement="""    # Follow upstream Make_mvc.mak: use DOS line endings for .in fixtures
    # before dotest.in resets ff to the platform default. Preserve raw bytes.
    source=td/(name+'.in')
    source.write_bytes((UPSTREAM/'src/testdir'/(name+'.in')).read_bytes().replace(b'\\n',b'\\r\\n'))
"""
assert needle in s;s=s.replace(needle,replacement+needle)
s=s.replace("passed=code==0 and actual is not None and actual.replace(b'\\r\\n',b'\\n')==expected", "passed=code==0 and actual is not None and (actual==expected or actual.replace(b'\\r\\n',b'\\n')==expected)")
p.write_text(s)
p=r/'tests/upstream_report.py';s=p.read_text().replace("actual.replace(b'\\r\\n',b'\\n') == expected", "(actual == expected or actual.replace(b'\\r\\n',b'\\n') == expected)");p.write_text(s)
