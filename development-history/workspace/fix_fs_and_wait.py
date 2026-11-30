from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'os_x68k.h';s=p.read_text()+'''
#include <sys/stat.h>
int x68_stat(const char *name, struct stat *result);
#define stat(n,s) x68_stat((n),(s))
#undef mch_remove
int mch_remove(unsigned char *name);
''';p.write_text(s)
p=r/'os_x68k.c';s=p.read_text()
pos=s.index('static int saved_break')
s=s[:pos]+'''/* DOS_FILES does not accept a trailing directory separator. */
#undef stat
int x68_stat(const char *name, struct stat *result)
{
    char path[MAXPATHL];
    size_t len=strlen(name);
    if (len>=sizeof path) { errno=ENAMETOOLONG; return -1; }
    memcpy(path,name,len+1);
    while (len>1 && (path[len-1]=='/' || path[len-1]=='\\\\')
            && !(len==3 && path[1]==':')) path[--len]=0;
    if (len==1 && (path[0]=='/' || path[0]=='\\\\')) strcat(path,".");
    else if (len==3 && path[1]==':' && (path[2]=='/' || path[2]=='\\\\')) strcat(path,".");
    return stat(path,result);
}
#define stat(n,s) x68_stat((n),(s))
int mch_remove(char_u *name)
{
    int attr=_dos_chmod((char *)name,-1);
    if (attr>=0 && (attr&1)) _dos_chmod((char *)name,attr&~1);
    return unlink((char *)name);
}
''' + s[pos:]
s=s.replace('            return FALSE;\n        }\n        if (ms == 0)', '        }\n        if (ms == 0)',1)
needle='int mch_inchar(char_u *buf, int len, long ms, int change)'
s=s.replace(needle,'''static int wait_with_timers(long ms, int *interrupted, int ignore)
{
    return ui_wait_for_chars_or_timer(ms,wait_chars,interrupted,ignore)==OK;
}
'''+needle)
s=s.replace('inchar_loop(buf, len, ms, change, wait_chars, NULL)', 'inchar_loop(buf, len, ms, change, wait_with_timers, NULL)')
p.write_text(s)
p=r/'prepare.py';s=p.read_text()
needle="put(src/'optiondefs.h',f)"
patch='''a=f.index('    {"shortname",')
b=f.index('    {"showbreak",',a)
f=f[:a]+f[a:b].replace('(char_u *)FALSE, (char_u *)0L','(char_u *)TRUE, (char_u *)0L')+f[b:]
'''
assert needle in s;s=s.replace(needle,patch+needle);p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
s=s.replace("        'set runtimepath=$VIMRUNTIME',", "        'set runtimepath=$VIMRUNTIME',\n        'set helpfile=$VIMRUNTIME/doc/help.txt',")
p.write_text(s)
