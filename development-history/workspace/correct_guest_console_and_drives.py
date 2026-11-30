from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare_run68.py';s=p.read_text()
needle='p.write_text(s,encoding="utf-8")'
insert='''# NAMESTS must not overwrite an explicit/current drive with the initial A:.
a=s.index('static Long Namests(Long name, Long buf) {');b=s.index('static Long Nameck(Long name, Long buf) {',a)
part=s[a:b].replace("mem_set(buf + 1, toupper(nbuf[0]) - 'A', S_BYTE);", "drv = toupper(nbuf[0]) - 'A';")
part=part.replace("UByte drv = path[0] - 'A';", "drv = path[0] - 'A';")
part=part.replace('  if (strlen(&(nbuf[i])) > 8) /* 本当はエラーではない */\\n    return (-13);\\n','')
part=part.replace("  memcpy(buf_ptr + 67, &(nbuf[i]), strlen(&(nbuf[i])));", "  size_t namelen=strlen(nbuf+i);\\n  memcpy(buf_ptr+67, nbuf+i, namelen<8 ? namelen : 8);\\n  memset(buf_ptr+78, ' ', 10);\\n  if (namelen>8) memcpy(buf_ptr+78,nbuf+i+8,namelen-8);")
s=s[:a]+part+s[b:]
# Original host stdin may be NUL in a headless run. It represents guest CON,
# whereas an actual guest OPEN/DUP2 disk handle must retain its disk type.
s=s.replace('        HANDLE handle=finfo[fno].host.handle;', '        if (finfo[fno].is_console) return finfo[fno].mode==0 ? 0x80C1 : 0x80C2;\\n        HANDLE handle=finfo[fno].host.handle;',1)
'''
assert needle in s;s=s.replace(needle,insert+needle,1)
needle='# Reuse the official CMake source list'
insert='''h=dst/'src/run68.h';ht=h.read_text(encoding='utf8').replace('  bool is_opened;', '  bool is_opened;\\n  bool is_console;');h.write_text(ht,encoding='utf8')
f=dst/'src/dos_file.c';ft=f.read_text(encoding='utf8').replace('  f->is_opened = false;', '  f->is_opened = false;\\n  f->is_console = false;').replace('  f->is_opened = true;', '  f->is_opened = true;\\n  f->is_console = false;');f.write_text(ft,encoding='utf8')
f=dst/'src/run68.c';ft=f.read_text(encoding='utf8').replace('  SetFinfo(fileno, hostfile, mode, 0);','  SetFinfo(fileno, hostfile, mode, 0)->is_console=true;');f.write_text(ft,encoding='utf8')
'''
assert needle in s;s=s.replace(needle,insert+needle,1)
s=s.replace("for name in ['doscall.c','line_b.c','host_win32.c']:", "for name in ['doscall.c','line_b.c','host_win32.c','run68.h','run68.c','dos_file.c']:")
s=s.replace("'IOCTRL reports actual redirected disk/pipe/console/NUL handle attributes'", "'IOCTRL preserves guest CON through DUP/EXEC and identifies redirected disk/pipe/NUL handles','NAMESTS preserves explicit/current drive and supports 18-byte basenames'")
compile(s,str(p),'exec');p.write_text(s)
p=r/'os_x68k.c';s=p.read_text()
s=s.replace("return vim_ispathsep(*p) || (ASCII_ISALPHA(p[0]) && p[1] == ':' && vim_ispathsep(p[2]));", "return ASCII_ISALPHA(p[0]) && p[1] == ':' && vim_ispathsep(p[2]);",1)
s+='\nunsigned long x68_seed_ticks(void) { return ticks(); }\n';p.write_text(s)
p=r/'os_x68k.h';s=p.read_text();s+='\nunsigned long x68_seed_ticks(void);\n';p.write_text(s)
p=r/'prepare.py';s=p.read_text().replace('static UINT32_T seed_sequence;', 'static UINT32_T seed_sequence;\n        *x ^= x68_seed_ticks();',1);p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text().replace("'set nocompatible nomore fileformat=unix fileformats=unix,dos',", "'set nocompatible nomore fileformat=unix fileformats=unix,dos',\n        'set viminfofile=',",1);p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text()
needle="        if filename=='test_writefile.vim':"
replacement=needle+"\n            text=text.replace('Xwfcfile~','Xwfcfil~').replace('Xwf2file_conversion_err','Xwf2conv_err')"
assert needle in s;s=s.replace(needle,replacement,1)
needle="            text=text.replace('GetLatestVimScripts.dat','GetLatestVimScr.dat')"
insert=needle+'''\n            text=text.replace('func Test_glvs_default_vmb()\\n', "func Test_glvs_default_vmb()\\n  if !executable('wget') && !executable('curl')\\n    throw 'Skipped: native wget/curl HTTP client missing; this Newlib configuration has no TCP/socket layer'\\n  endif\\n",1)'''
assert needle in s;s=s.replace(needle,insert,1);p.write_text(s)
