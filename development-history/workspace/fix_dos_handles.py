from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/prepare_run68.py');s=p.read_text()
needle='p.write_text(s,encoding="utf-8")'
patch='''# Give each nested process its own descriptor table. DuplicateHandle shares
# file offsets while allowing independent closes and stdio redirection.
iohelpers=r"""
#ifdef _WIN32
static FILEINFO exec_files[NEST_MAX][FILE_MAX];
static bool DuplicateFinfo(FILEINFO *dest, const FILEINFO *src) {
  *dest = *src;
  if (src->is_opened) {
    if (!DuplicateHandle(GetCurrentProcess(), src->host.handle,
          GetCurrentProcess(), &dest->host.handle, 0, FALSE,
          DUPLICATE_SAME_ACCESS)) return false;
    if (src->onmemory.buffer) {
      dest->onmemory.buffer = malloc(src->onmemory.length);
      if (!dest->onmemory.buffer) { CloseHandle(dest->host.handle); return false; }
      memcpy(dest->onmemory.buffer, src->onmemory.buffer, src->onmemory.length);
    }
  }
  dest->nest = nest_cnt;
  return true;
}
static bool SaveExecFiles(void) {
  memcpy(exec_files[nest_cnt], finfo, sizeof exec_files[0]);
  for (int i=0; i<FILE_MAX; ++i) {
    FILEINFO copy;
    if (!DuplicateFinfo(&copy, &exec_files[nest_cnt][i])) {
      for (int j=0; j<i; ++j) if (finfo[j].is_opened) CloseFile(&finfo[j]);
      memcpy(finfo, exec_files[nest_cnt], sizeof exec_files[0]);
      return false;
    }
    copy.nest = nest_cnt + 1;
    finfo[i] = copy;
  }
  return true;
}
static void RestoreExecFiles(void) {
  memcpy(finfo, exec_files[nest_cnt], sizeof exec_files[0]);
}
#endif
"""
s=s.replace('static Long exec_rd[NEST_MAX][8]',iohelpers+'\\nstatic Long exec_rd[NEST_MAX][8]',1)
s=s.replace('for (i = HUMAN68K_USER_FILENO_MIN; i < FILE_MAX; i++)', 'for (i = nest_cnt ? 0 : HUMAN68K_USER_FILENO_MIN; i < FILE_MAX; i++)',1)
s=s.replace('  RestoreExecRegisters();', '  RestoreExecRegisters();\\n  RestoreExecFiles();',1)
s=s.replace('      RestoreExecRegisters();', '      RestoreExecRegisters();\\n      RestoreExecFiles();',1)
s=s.replace('  SaveExecRegisters();\\n  nest_pc[nest_cnt] = pc;', '  if (md == 0 && !SaveExecFiles()) { Mfree(child.address); return DOSE_NOMEM; }\\n  SaveExecRegisters();\\n  nest_pc[nest_cnt] = pc;',1)
start=s.index('static void Exec4(Long adr) {')
s=s[:start]+s[start:].replace('  SaveExecRegisters();', '  if (!SaveExecFiles()) { rd[0]=DOSE_NOMEM; return; }\\n  SaveExecRegisters();',1)
start=s.index('static Long Dup(short org) {')
end=s.rfind('/*',start,s.index('static Long Dskfre(short drv',start))
s=s[:start]+r"""static Long Dup(short org) {
  if (org < 0 || org >= FILE_MAX || !finfo[org].is_opened) return DOSE_BADF;
  Long ret=FindFreeFileNo();
  if (ret<0) return ret;
  FILEINFO copy;
  if (!DuplicateFinfo(&copy,&finfo[org])) return DOSE_NOMEM;
  finfo[ret]=copy;
  return ret;
}
static Long Dup2(short org, short new) {
  if (org<0 || org>=FILE_MAX || new<0 || new>=FILE_MAX || !finfo[org].is_opened) return DOSE_BADF;
  if (org==new) return 0;
  FILEINFO copy;
  if (!DuplicateFinfo(&copy,&finfo[org])) return DOSE_NOMEM;
  if (finfo[new].is_opened) CloseFile(&finfo[new]);
  finfo[new]=copy;
  return 0;
}

"""+s[end:]
s=s.replace('  if (hdl <= HUMAN68K_SYSTEM_FILENO_MAX) return DOSE_SUCCESS;', '  if (hdl < 0 || hdl >= FILE_MAX) return DOSE_BADF;')
'''
assert needle in s;s=s.replace(needle,patch+'\n'+needle)
# Duplicate root standard handles too, so guest closes cannot close host CRT IO.
needle='# Reuse the official CMake source list'
extra='''host=dst/'src/host_win32.c'
host_text=host.read_text(encoding='utf-8')
host_text=host_text.replace('  HostFileInfoMember hostfile = {fileno_to_handle(fileno)};', "  HANDLE original=fileno_to_handle(fileno), owned=NULL;\\n  if (original && original!=INVALID_HANDLE_VALUE)\\n    DuplicateHandle(GetCurrentProcess(),original,GetCurrentProcess(),&owned,0,FALSE,DUPLICATE_SAME_ACCESS);\\n  HostFileInfoMember hostfile = {owned};")
host.write_text(host_text,encoding='utf-8')
'''
s=s.replace(needle,extra+needle)
p.write_text(s)
