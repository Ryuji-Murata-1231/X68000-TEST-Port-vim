#!/usr/bin/env python3
"""Build private source tree without changing downloaded upstream sources."""
import pathlib, shutil, re, subprocess, json, difflib
def put(path, text):
    if not path.exists() or path.read_text() != text:
        path.write_text(text)
root=pathlib.Path(__file__).resolve().parent
up=(root/'../../sources/vim').resolve()
build=root/'build'
if not (build/'src/vim.h').exists():
    build.mkdir(exist_ok=True)
    shutil.copytree(up/'src',build/'src',dirs_exist_ok=True)
src=build/'src'
v=(up/'src/vim.h').read_text()
pos=v.index('\n',v.index('# include "os_unix.h"'))
v=v[:pos]+'\n# ifdef X68K\n#  include "os_x68k.h"\n# endif'+v[pos:]
v=v.replace('#ifdef __CYGWIN__\n# define O_EXTRA', '#if defined(__CYGWIN__) || defined(X68K)\n# define O_EXTRA')
put(src/'vim.h',v)
t=(up/'src/term.c').read_text()
x=r'''static tcap_entry_T builtin_x68k[] = {
    {(int)KS_CE, "\033[K"}, {(int)KS_CL, "\033[H\033[2J"},
    {(int)KS_CM, "\033[%i%d;%dH"}, {(int)KS_ME, "\033[0m"},
    {(int)KS_MR, "\033[7m"}, {(int)KS_MD, "\033[1m"},
    {(int)KS_MS, "y"}, {(int)KS_LE, "\b"},
    {(int)KS_VI, "\033[>5l"}, {(int)KS_VE, "\033[>5h"},
    {K_UP, "\033[A"}, {K_DOWN, "\033[B"},
    {K_RIGHT, "\033[C"}, {K_LEFT, "\033[D"},
    {K_BS, "\010"}, {K_DEL, "\177"},
    {(int)KS_NAME, NULL}
};
'''
t=t.replace('static tcap_entry_T builtin_ansi[] = {',x+'static tcap_entry_T builtin_ansi[] = {')
t=t.replace('builtin_tcap_T builtin_terminals[] = {','builtin_tcap_T builtin_terminals[] = {\n#ifdef X68K\n    {"x68k", builtin_x68k},\n#endif')
t=t.replace('# define DEFAULT_TERM\t(char_u *)"ansi"','# ifdef X68K\n#  define DEFAULT_TERM (char_u *)"x68k"\n# else\n#  define DEFAULT_TERM (char_u *)"ansi"\n# endif')
put(src/'term.c',t)
f=(up/'src/cmdexpand.c').read_text().replace('#if defined(MSWIN)', '#if defined(MSWIN) || defined(X68K)')
put(src/'cmdexpand.c',f)
f=(up/'src/mbyte.c').read_text().replace('enc_locale(void)\n{', 'enc_locale(void)\n{\n#ifdef X68K\n    return enc_canonize((char_u *)"cp932");\n#endif')
f=f.replace('#if defined(MSWIN) || defined(WIN32UNIX)\n\t    // enc_dbcs', '#if defined(X68K)\n            n = enc_dbcs == DBCS_JPN\n                ? (((i >= 0x81 && i <= 0x9f) || (i >= 0xe0 && i <= 0xfc)) ? 2 : 1)\n                : ((i & 0x80) ? 2 : 1);\n#elif defined(MSWIN) || defined(WIN32UNIX)\n\t    // enc_dbcs')
put(src/'mbyte.c',f)

# Human68k has no inode identities: compare canonical names instead.
f=(up/'src/fileio.c').read_text().replace('#ifdef UNIX\n    {\n\tstat_T\tst_to;', '#if defined(UNIX) && !defined(X68K)\n    {\n\tstat_T\tst_to;')
put(src/'fileio.c',f)
f=(up/'src/bufwrite.c').read_text().replace('if (st_new.st_dev == st_old.st_dev\n\t\t\t\t\t    && st_new.st_ino == st_old.st_ino)', 'if (fnamecmp(backup, fname) == 0)')
put(src/'bufwrite.c',f)
f=(up/'src/buffer.c').read_text().replace('return (buf->b_dev_valid', 'return (FALSE /* Human68k has no inode identity */ && buf->b_dev_valid')
put(src/'buffer.c',f)
f=(up/'src/filepath.c').read_text().replace('if (st1.st_dev == st2.st_dev && st1.st_ino == st2.st_ino)', 'if (vim_FullName(exp1, full1, MAXPATHL, FALSE) == OK\n        && vim_FullName(s2, full2, MAXPATHL, FALSE) == OK\n        && fnamecmp(full1, full2) == 0)')
f=f.replace('get_past_head(char_u *path)\n{', 'get_past_head(char_u *path)\n{')
a=f.index('get_past_head(char_u *path)')
b=f.index('vim_ispathsep(int c)',a)
f=f[:a]+f[a:b].replace('#if defined(MSWIN)', '#if defined(MSWIN) || defined(X68K)')+f[b:]
f=f.replace('vim_ispathsep(int c)\n{\n#ifdef UNIX', 'vim_ispathsep(int c)\n{\n#if defined(UNIX) && !defined(X68K)')
put(src/'filepath.c',f)
f=(up/'src/findfile.c').read_text().replace('# ifdef UNIX\n    // Posix says', '# if defined(UNIX) && !defined(X68K)\n    // Posix says')
# Human68k has no device/inode identity, including visited-directory caches.
f=re.sub(r'#(\s*)ifdef UNIX', r'#\1if defined(UNIX) && !defined(X68K)', f)
put(src/'findfile.c',f)
f=(up/'src/memline.c').read_text().replace('if (mch_fstat(f1, &s1) != -1', 'if (FALSE /* no inode identities on Human68k */ && mch_fstat(f1, &s1) != -1')
put(src/'memline.c',f)
f=(up/'src/viminfo.c').read_text().replace('if (!shortname && st_new.st_dev == st_old.st_dev\n\t\t\t\t\t\t&& st_new.st_ino == st_old.st_ino)', 'if (!shortname && fnamecmp(tempname, fname) == 0)')
put(src/'viminfo.c',f)
f=(up/'src/version.c').read_text().replace('#if !defined(USE_SYSTEM) && defined(UNIX)', '#if !defined(USE_SYSTEM) && defined(UNIX) && !defined(X68K)')
put(src/'version.c',f)

f=(up/'src/optiondefs.h').read_text()
a=f.index('    {"regexpengine",')
b=f.index('    {"relativenumber",',a)
f=f[:a]+f[a:b].replace('(char_u *)0L, (char_u *)0L','(char_u *)1L, (char_u *)0L')+f[b:]
a=f.index('    {"shell",')
b=f.index('    {"shellcmdflag",',a)
f=f[:a]+f[a:b].replace('(char_u *)"sh",','(char_u *)"command.x",')+f[b:]
a=f.index('    {"shellcmdflag",')
b=f.index('    {"shellpipe",',a)
f=f[:a]+f[a:b].replace('(char_u *)"-c",','(char_u *)"/c",')+f[b:]
a=f.index('    {"shellpipe",')
b=f.index('    {"shellquote",',a)
f=f[:a]+f[a:b].replace('(char_u *)"| tee",','(char_u *)">",')+f[b:]
put(src/'optiondefs.h',f)


(src/'auto').mkdir(exist_ok=True)
put(src/'auto/config.h',(root/'config.h').read_text())
put(src/'os_x68k.h',(root/'os_x68k.h').read_text())
put(src/'auto/osdef.h','/* Newlib headers supply declarations. */\n')
put(src/'auto/pathdef.c','''#include "vim.h"
char_u *default_vim_dir = (char_u *)"";
char_u *default_vimruntime_dir = (char_u *)"";
char_u *all_cflags = (char_u *)"m68k-xelf-gcc -m68000 -O2 -g Newlib";
char_u *all_lflags = (char_u *)"elf2x68k Newlib -lm";
char_u *compiled_user = (char_u *)"X68000 port";
char_u *compiled_sys = (char_u *)"Human68k / elf2x68k";
''')
m=re.search(r'^BASIC_SRC = (.*?)(?=\n\n)',(up/'src/Makefile').read_text(),re.M|re.S).group(1)
names=re.findall(r'[\w/]+\.c',m)
names=[n for n in names if n not in ('os_unix.c','auto/pathdef.c')]
names += ['xdiff/xdiffi.c','xdiff/xemit.c','xdiff/xprepare.c','xdiff/xutils.c','xdiff/xhistogram.c','xdiff/xpatience.c']
put(build/'sources.mk','CORE_NAMES := '+' '.join(n[:-2] for n in names)+'\n')
commit=subprocess.check_output(['git','-C',str(up),'rev-parse','HEAD'],text=True).strip()
put(root/'UPSTREAM.json',json.dumps({'repository':'https://github.com/vim/vim','commit':commit,'version':'9.2.1428','retrieved':'2026-11-29','license':'Vim license: upstream LICENSE and runtime/doc/uganda.txt'},indent=2)+'\n')

(build/'sources.mk').touch()

patchdir=root/'patches'
patchdir.mkdir(exist_ok=True)
changed=['vim.h','term.c','cmdexpand.c','mbyte.c','fileio.c','bufwrite.c','buffer.c','filepath.c','findfile.c','memline.c','viminfo.c','version.c','optiondefs.h']
patch=''
for name in changed:
    patch+=''.join(difflib.unified_diff((up/'src'/name).read_text().splitlines(True),(src/name).read_text().splitlines(True),fromfile='a/src/'+name,tofile='b/src/'+name))
put(patchdir/'vim-x68k.patch',patch)
shutil.copyfile(up/'LICENSE',root/'VIM-LICENSE')
