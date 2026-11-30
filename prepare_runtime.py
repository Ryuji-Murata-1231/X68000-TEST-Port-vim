"""Generate small Human68k runtime overlays from the pinned upstream."""
from pathlib import Path
import difflib
r=Path(__file__).resolve().parent
up=(r/'../../sources/vim/runtime').resolve()
name='autoload/getscript.vim'
original=(up/name).read_text(encoding='utf-8')
ported=original.replace('GetLatestVimScripts.dat','GetLatestVimScr.dat')
(r/'runtime/autoload').mkdir(parents=True,exist_ok=True)
(r/'runtime'/name).write_text(ported,encoding='utf-8',newline='\n')
(r/'patches/runtime-x68k.patch').write_text(''.join(difflib.unified_diff(original.splitlines(True),ported.splitlines(True),fromfile='upstream/runtime/'+name,tofile='human68k/runtime/'+name)),encoding='utf-8',newline='\n')
# HTML extensions exceed Human68k's three-byte extension limit.
name='syntax/2html.vim'
original=(up/name).read_text(encoding='utf-8')
ported=original.replace("(settings.use_xhtml ? 'xhtml' : 'html')", "(has('human68k') ? 'htm' : (settings.use_xhtml ? 'xhtml' : 'html'))")
(r/'runtime/syntax').mkdir(parents=True,exist_ok=True)
(r/'runtime'/name).write_text(ported,encoding='utf-8',newline='\n')
with (r/'patches/runtime-x68k.patch').open('a',encoding='utf-8',newline='\n') as f:
 f.write(''.join(difflib.unified_diff(original.splitlines(True),ported.splitlines(True),fromfile='upstream/runtime/'+name,tofile='human68k/runtime/'+name)))
(r/'build/runtime.stamp').touch()

# Local netrw uses drive-qualified paths and DOS quoting on Human68k. Keep
# its Windows-only external commands guarded by real has('win32').
for name in ['pack/dist/opt/netrw/autoload/netrw.vim','pack/dist/opt/netrw/autoload/netrw/fs.vim','pack/dist/opt/netrw/autoload/netrw/os.vim']:
 original=(up/name).read_text(encoding='utf-8')
 ported=original
 ported=ported.replace("has('win32')", "(has('win32') || has('human68k'))").replace('has("win32")', '(has("win32") || has("human68k"))')
 if name.endswith('/netrw.vim'):
  # Preserve real Windows command defaults; only path handling is shared.
  a=ported.index('if !exists("g:netrw_localcopycmd")')
  b=ported.index('call s:NetrwInit("g:netrw_liststyle"',a)
  defaults=original[original.index('if !exists("g:netrw_localcopycmd")'):original.index('call s:NetrwInit("g:netrw_liststyle"')]
  defaults=defaults.replace('elseif has("unix") || has("macunix")', 'elseif has("unix") || has("macunix") || has("human68k")')
  ported=ported[:a]+defaults+ported[b:]
 target=r/'runtime'/name
 target.parent.mkdir(parents=True,exist_ok=True);target.write_text(ported,encoding='utf-8',newline='\n')
 with (r/'patches/runtime-x68k.patch').open('a',encoding='utf-8',newline='\n') as f:
  f.write(''.join(difflib.unified_diff(original.splitlines(True),ported.splitlines(True),fromfile='upstream/runtime/'+name,tofile='human68k/runtime/'+name)))

# Human68k help performance: authored bounded grammars; include the patches.
for name in ['syntax/help.vim','syntax/helpcode.vim']:
 original=(up/name).read_text(encoding='utf-8') if (up/name).exists() else ''
 ported=(r/'runtime'/name).read_text(encoding='utf-8')
 with (r/'patches/runtime-x68k.patch').open('a',encoding='utf-8',newline='\n') as out:
  out.write(''.join(difflib.unified_diff(original.splitlines(True),ported.splitlines(True),fromfile='upstream/runtime/'+name if original else '/dev/null',tofile='human68k/runtime/'+name)))

name='filetype.vim'
original=(up/name).read_text(encoding='utf-8')
ported=original
for func in ['DetectFromName','DetectFromExt']:
 ported=ported.replace('call dist#ft#'+func+'()', 'if !did_filetype() | call dist#ft#'+func+'() | endif')
(r/'runtime'/name).write_text(ported,encoding='utf-8',newline='\n')
with (r/'patches/runtime-x68k.patch').open('a',encoding='utf-8',newline='\n') as out:
 out.write(''.join(difflib.unified_diff(original.splitlines(True),ported.splitlines(True),fromfile='upstream/runtime/'+name,tofile='human68k/runtime/'+name)))
