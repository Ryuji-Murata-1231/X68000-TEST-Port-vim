from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tools/nativefs.c';s=p.read_text();s=s.replace('''            struct fdent {char *name;unsigned int flags;};
            extern struct fdent __fd_list[];
            __fd_list[0].flags|=O_BINARY;__fd_list[1].flags|=O_BINARY;
''','');p.write_text(s)
p=r/'prepare_runtime.py';s=p.read_text();s+='''
# Local netrw uses drive-qualified paths and DOS quoting on Human68k. Keep
# its Windows-only external commands guarded by real has('win32').
for name in ['pack/dist/opt/netrw/autoload/netrw.vim','pack/dist/opt/netrw/autoload/netrw/fs.vim','pack/dist/opt/netrw/autoload/netrw/os.vim']:
 original=(up/name).read_text()
 ported=original
 if name.endswith('/netrw.vim'):
  for condition in ['(has("unix") || has("win32") || g:netrw_cygwin)', '(prefixdir =~ \'^\\\\a:/\' && has("win32"))']:
   ported=ported.replace(condition,condition[:-1]+' || has("human68k"))')
  ported=ported.replace('elseif has("unix") || has("macunix")', 'elseif has("unix") || has("macunix") || has("human68k")')
  ported=ported.replace('|| has(\'win32\') ? \'[\\\\/:]$\'', '|| has(\'win32\') || has(\'human68k\') ? \'[\\\\/:]$\'')
 else:
  ported=ported.replace("has('win32')", "(has('win32') || has('human68k'))").replace('has("win32")', '(has("win32") || has("human68k"))')
 target=r/'runtime'/name
 target.parent.mkdir(parents=True,exist_ok=True);target.write_text(ported)
 with (r/'patches/runtime-x68k.patch').open('a') as f:
  f.write(''.join(difflib.unified_diff(original.splitlines(True),ported.splitlines(True),fromfile='upstream/runtime/'+name,tofile='human68k/runtime/'+name)))
'''
# Avoid quoting generated Python source: construct the few main-script
# substitutions directly as repr literals.
a=s.index(" if name.endswith('/netrw.vim'):",s.index('# Local netrw'))
b=s.index(' else:\n  ported=ported.replace',a)
block=" if name.endswith('/netrw.vim'):\n"
for old,new in [
 ('(has("unix") || has("win32") || g:netrw_cygwin)', '(has("unix") || has("win32") || has("human68k") || g:netrw_cygwin)'),
 ('(prefixdir =~ \'^\\a:/\' && has("win32"))','(prefixdir =~ \'^\\a:/\' && (has("win32") || has("human68k")))'),
 ('elseif has("unix") || has("macunix")','elseif has("unix") || has("macunix") || has("human68k")'),
 ("has(\"amiga\") || has('win32') ?", "has(\"amiga\") || has('win32') || has('human68k') ?")]:
 block+='  ported=ported.replace('+repr(old)+','+repr(new)+')\n'
s=s[:a]+block+s[b:];p.write_text(s)
import py_compile;py_compile.compile(str(p),doraise=True)
print('netrw path overlay prepared')
