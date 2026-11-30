from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'os_x68k.c'
s=p.read_text()
if 'X68EXIT code=' not in s:
    s=s.replace('void mch_exit(int r)\n{', '''void mch_exit(int r)
{
    extern char *_PSTA, *_HSTA, *_HMAX;
    fprintf(stderr,"X68EXIT code=%d caller=%lx heap=%ld/%ld\\n",r,
        (unsigned long)((char *)__builtin_return_address(0)-_PSTA),
        (long)((char *)sbrk(0)-_HSTA),(long)(_HMAX-_HSTA));''')
p.write_text(s)
p=r/'build/src/main.c'
s=p.read_text()
if 'X68GETOUT code=' not in s:
    s=s.replace('getout(int exitval)\n{', '''getout(int exitval)
{
#ifdef X68K
    extern char *_PSTA;
    fprintf(stderr,"X68GETOUT code=%d caller=%lx exexit=%d\\n",exitval,
        (unsigned long)((char *)__builtin_return_address(0)-_PSTA),ex_exitval);
#endif''')
p.write_text(s)
p=r/'build/src/alloc.c'
s=p.read_text()
if 'X68OOM size=' not in s:
    s=s.replace('    if (message && p == NULL)\n', '    if (p == NULL) fprintf(stderr,"X68OOM size=%lu\\n",(unsigned long)size);\n    if (message && p == NULL)\n')
p.write_text(s)
print('Exit and allocation diagnostics enabled')
