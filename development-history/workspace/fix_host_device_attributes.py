from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare_run68.py';s=p.read_text()
needle="p.write_text(s,encoding='utf-8')"
if needle not in s:needle='p.write_text(s, encoding="utf-8")'
if needle not in s:needle='p.write_text(s,encoding="utf-8")'
assert needle in s
insert='''# IOCTRL must describe the current handle after DUP2, not its number.
a=s.index('    case 0:\\n      fno = (short)mem_get(stack_adr, S_WORD);',s.index('static Long Ioctrl(short mode, Long stack_adr) {'))
b=s.index('    case 6:',a)
s=s[:a]+\'''    case 0:
      fno = (short)mem_get(stack_adr, S_WORD);
      if (fno<0 || fno>=FILE_MAX || !finfo[fno].is_opened) return DOSE_BADF;
#ifdef _WIN32
      {
        HANDLE handle=finfo[fno].host.handle;
        DWORD mode;
        if (GetFileType(handle)!=FILE_TYPE_CHAR) return 0;
        if (!GetConsoleMode(handle,&mode)) return 0x8004; /* NUL */
        return finfo[fno].mode==0 ? 0x80C1 : 0x80C2;
      }
#else
      return isatty(fileno(finfo[fno].host.fp)) ? (finfo[fno].mode==0 ? 0x80C1 : 0x80C2) : 0;
#endif
\'''+s[b:]
'''
s=s.replace(needle,insert+needle,1)
s=s.replace("'DOS_DUP/DUP2/CLOSE support standard handles'", "'DOS_DUP/DUP2/CLOSE support standard handles','IOCTRL reports actual redirected disk/pipe/console/NUL handle attributes'")
compile(s,str(p),'exec');p.write_text(s)
p=r/'tests/subst_helper.py';s=p.read_text().replace("'GHIJKLMNOPQRSTUVWXYZF'","'GHIJKLMNOPF'");p.write_text(s)
