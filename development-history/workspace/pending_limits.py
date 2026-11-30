from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text();marker="put(src/'optiondefs.h',f)"
insert="""a=f.index('    {"termresize",')
b=f.index('    {"termsync",',a)
f=f[:a]+f[a:b].replace('#ifdef UNIX','#if defined(UNIX) && !defined(X68K)')+f[b:]
"""
assert marker in s;s=s.replace(marker,insert+marker,1);p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text().replace("'test_filetype.vim']:","'test_filetype.vim','test_indent.vim','test_listener.vim']:")
marker="        reasons={"
insert="""        # These assertions require allocations larger than the entire
        # supported 12 MiB machine, not just a too-short watchdog timeout.
"""
s=s.replace(marker,insert+marker,1)
s=s.replace("            'test_cd.vim':", "            'test_indent.vim': {'Test_indent_overflow_count': 'The INT_MAX indentation test allocates at least 268435466 bytes; the target has 12 MiB total RAM'},\n            'test_listener.vim': {'Test_listener_text_size_limit': 'The test simultaneously holds a 5 MiB input, buffer/undo and listener text copies in addition to Vim; this exceeds the supported 12 MiB machine'},\n            'test_cd.vim':",1)
p.write_text(s)
p=r/'prepare_run68.py';s=p.read_text().replace('Private run68x host build: implement Human68k zero-byte WRITE truncation.','Private run68x host build: MC68000 flags and Human68k DOS compatibility.')
s=s.replace("'change':'DOS WRITE length=0 truncates at current offset'", "'changes':['DOS WRITE length=0 truncates at current offset','DOS_FILES/NFILES basename and extension fields plus search handle cleanup','CMPA.W computes longword flags after sign extension','DOS EXEC saves parent registers and independently duplicated descriptor tables','DOS_DUP/DUP2/CLOSE support standard handles']")
needle="shutil.copyfile(up/'LICENCE',root/'tools'/'run68-LICENCE')"
s=s.replace(needle,"""patch=''
for name in ['doscall.c','line_b.c','host_win32.c']:
    patch+=''.join(difflib.unified_diff((up/'src'/name).read_text(encoding='utf-8').splitlines(True),(dst/'src'/name).read_text(encoding='utf-8').splitlines(True),fromfile='a/src/'+name,tofile='b/src/'+name))
(root/'tools/run68-compat.patch').write_text(patch,encoding='utf-8')
"""+needle)
p.write_text(s)
