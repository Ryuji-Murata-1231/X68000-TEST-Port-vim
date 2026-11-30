from pathlib import Path
import shutil
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text();a=s.index('            # Feed identical byte strings');b=s.index("        elif filename=='test_system.vim':",a);s=s[:a]+s[b:]
s=s.replace("            if filename=='test_options.vim':", "            if filename=='test_vim9_import.vim':\n                text=text.replace('Xexportvalue_', 'Xev_')\n            if filename=='test_options.vim':")
p.write_text(s)
shutil.copy2('native_printf.c',r/'tools/printf.c')
p=r/'Makefile';s=p.read_text().replace('NATIVE_HELPERS := tools/cat.x','NATIVE_HELPERS := tools/printf.x tools/cat.x');s=s.replace('tools/cat.x: tools/nativefs.c','tools/printf.x: tools/printf.c\n\t$(CC) $(CFLAGS) -o $@ $<\ntools/cat.x: tools/nativefs.c');p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text().replace("['cat','cp','mv']", "['cat','cp','mv','printf']");p.write_text(s)
p=r/'prepare_runtime.py';s=p.read_text();a=s.index(" if name.endswith('/netrw.vim'):");b=s.index(' target=r/',a)
block=''' ported=ported.replace("has('win32')", "(has('win32') || has('human68k'))").replace('has("win32")', '(has("win32") || has("human68k"))')
 if name.endswith('/netrw.vim'):
  # Preserve real Windows command defaults; only path handling is shared.
  a=ported.index('if !exists("g:netrw_localcopycmd")')
  b=ported.index('call s:NetrwInit("g:netrw_liststyle"',a)
  defaults=original[original.index('if !exists("g:netrw_localcopycmd")'):original.index('call s:NetrwInit("g:netrw_liststyle"')]
  defaults=defaults.replace('elseif has("unix") || has("macunix")', 'elseif has("unix") || has("macunix") || has("human68k")')
  ported=ported[:a]+defaults+ported[b:]
'''
s=s[:a]+block+s[b:];p.write_text(s)
p=r/'prepare.py';s=p.read_text();anchor="patchdir=root/'patches'";s=s.replace(anchor,"f=(up/'src/vim9script.c').read_text().replace('else if (mch_isFullName(tv.vval.v_string))','else if (mch_isFullName(tv.vval.v_string) || vim_ispathsep(*tv.vval.v_string))')\nput(src/'vim9script.c',f)\n\n"+anchor);s=s.replace("changed=['search.c'", "changed=['vim9script.c','search.c'");p.write_text(s)
import py_compile
for path in ['prepare.py','prepare_runtime.py','tests/platform_adapt.py','tests/upstream_tests.py']:py_compile.compile(str(r/path),doraise=True)
print('round 3 prepared')
