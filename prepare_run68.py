#!/usr/bin/env python3
from source_commit import source_commit
"""Private run68x host build: MC68000 flags and Human68k DOS compatibility."""
import pathlib,shutil,subprocess,re,json,difflib,os
root=pathlib.Path(__file__).resolve().parent
up=(root/'../../sources/run68x-vim-reference').resolve()
dst=root/'build'/'run68x'
dst.mkdir(parents=True,exist_ok=True)
shutil.copytree(up/'src',dst/'src',dirs_exist_ok=True)
p=dst/'src'/'doscall.c'
s=p.read_text(encoding="utf-8")
needle='  if (len == 0) return 0;'
start=s.index('static Long Write(short hdl, Long buf, Long len) {')
idx=s.index(needle,start)
replacement='''  if (len == 0) {
#ifdef _WIN32
    return SetEndOfFile(finfo[hdl].host.handle) ? 0 : -19;
#else
    FILE *fp = finfo[hdl].host.fp;
    if (fflush(fp) != 0) return -19;
    return ftruncate(fileno(fp), ftell(fp)) == 0 ? 0 : -19;
#endif
  }'''
s=s[:idx]+s[idx:].replace(needle,replacement,1)

# Populate the 8.3 search fields used by Newlib stat(), in addition to name[23].
helper = """
static void SetFilesName(char *buf, const char *name) {
  const char *dot = strrchr(name, '.');
  size_t base = dot ? (size_t)(dot - name) : strlen(name);
  memset(buf + 10, ' ', 11);
  memcpy(buf + 10, name, base < 8 ? base : 8);
  if (dot) {
    size_t ext = strlen(dot + 1);
    memcpy(buf + 18, dot + 1, ext < 3 ? ext : 3);
  }
  strncpy(buf + 30, name, 22);
  buf[52] = 0;
}

"""
s=s.replace('static Long Files(Long buf, Long name, short atr) {', helper+'static Long Files(Long buf, Long name, short atr) {',1)
s=s.replace('  strncpy(&buf_ptr[30], f_data.cFileName, 22);\n  buf_ptr[30 + 22] = 0;', '  SetFilesName(buf_ptr, f_data.cFileName);')
# Stateless exact matches need no search handle.  Enumeration closes on EOF.
s=s.replace('  SetFilesName(buf_ptr, f_data.cFileName);\n\n  return 0;', "  SetFilesName(buf_ptr, f_data.cFileName);\n  if (strpbrk(name_ptr, \"*?\") == NULL) {\n    FindClose(handle);\n    *((HANDLE*)&buf_ptr[2]) = INVALID_HANDLE_VALUE;\n  }\n\n  return 0;",1)
s=s.replace('    if (!b) {\n      return -2;\n    }', '    if (!b) {\n      FindClose(handle);\n      *((HANDLE*)&buf_ptr[2]) = INVALID_HANDLE_VALUE;\n      return -2;\n    }',1)

# DOS EXEC must preserve the parent's registers except D0 (exit status).
# The Newlib wrapper relies on D2/A2 surviving, and children use both.
context = """
static Long exec_rd[NEST_MAX][8], exec_ra[NEST_MAX][7];
static void SaveExecRegisters(void) {
  memcpy(exec_rd[nest_cnt], rd, sizeof exec_rd[0]);
  memcpy(exec_ra[nest_cnt], ra, sizeof exec_ra[0]);
}
static void RestoreExecRegisters(void) {
  memcpy(rd + 1, exec_rd[nest_cnt] + 1, sizeof(Long) * 7);
  memcpy(ra, exec_ra[nest_cnt], sizeof exec_ra[0]);
}

"""
s=s.replace('// DOS _EXIT、DOS _EXIT2', context+'// DOS _EXIT、DOS _EXIT2',1)
s=s.replace('  nest_pc[nest_cnt] = pc;', '  SaveExecRegisters();\n  nest_pc[nest_cnt] = pc;')
s=s.replace('  nest_cnt--;\n  pc = nest_pc[nest_cnt];', '  nest_cnt--;\n  RestoreExecRegisters();\n  pc = nest_pc[nest_cnt];',1)
s=s.replace('      nest_cnt--;\n      pc = nest_pc[nest_cnt];', '      nest_cnt--;\n      RestoreExecRegisters();\n      pc = nest_pc[nest_cnt];',1)
# Mode 2 returns the resolved filename and an empty command tail when absent.
start=s.index('static Long Exec2(Long nm, Long cmd, Long env) {')
end=s.index('static Long Exec3(',start)
part=s[start:end].replace("  char* p = name_ptr;", "  cmd_ptr[0] = cmd_ptr[1] = 0;\n  char* p = name_ptr;")
part=part.replace('  if (fp == NULL) {\n    return 0;', '  if (fp == NULL) {\n    return -2;')
s=s[:start]+part+s[end:]

# Give each nested process its own descriptor table. DuplicateHandle shares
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
  for (int i=0; i<HUMAN68K_USER_FILENO_MIN; ++i)
    if (finfo[i].is_opened) CloseFile(&finfo[i]);
  memcpy(finfo, exec_files[nest_cnt], sizeof exec_files[0]);
}
#endif
"""
s=s.replace('static Long exec_rd[NEST_MAX][8]',iohelpers+'\nstatic Long exec_rd[NEST_MAX][8]',1)
# ALLCLOSE preserves the five standard descriptors; exit closes copies below.
s=s.replace('  RestoreExecRegisters();', '  RestoreExecRegisters();\n  RestoreExecFiles();',1)
s=s.replace('      RestoreExecRegisters();', '      RestoreExecRegisters();\n      RestoreExecFiles();',1)
s=s.replace('  SaveExecRegisters();\n  nest_pc[nest_cnt] = pc;', '  if (md == 0 && !SaveExecFiles()) { Mfree(child.address); return DOSE_NOMEM; }\n  SaveExecRegisters();\n  nest_pc[nest_cnt] = pc;',1)
start=s.index('static void Exec4(Long adr) {')
s=s[:start]+s[start:].replace('  SaveExecRegisters();', '  if (!SaveExecFiles()) { rd[0]=DOSE_NOMEM; return; }\n  SaveExecRegisters();',1)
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

# IOCTRL must describe the current handle after DUP2, not its number.
a=s.index('    case 0:\n      fno = (short)mem_get(stack_adr, S_WORD);',s.index('static Long Ioctrl(short mode, Long stack_adr) {'))
b=s.index('    case 6:',a)
s=s[:a]+'''    case 0:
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
'''+s[b:]
# NAMESTS must not overwrite an explicit/current drive with the initial A:.
a=s.index('static Long Namests(Long name, Long buf) {');b=s.index('static Long Nameck(Long name, Long buf) {',a)
part=s[a:b].replace("mem_set(buf + 1, toupper(nbuf[0]) - 'A', S_BYTE);", "drv = toupper(nbuf[0]) - 'A';")
part=part.replace("UByte drv = path[0] - 'A';", "drv = path[0] - 'A';")
part=part.replace('  if (strlen(&(nbuf[i])) > 8) /* 本当はエラーではない */\n    return (-13);\n','')
part=part.replace("  memcpy(buf_ptr + 67, &(nbuf[i]), strlen(&(nbuf[i])));", "  size_t namelen=strlen(nbuf+i);\n  memcpy(buf_ptr+67, nbuf+i, namelen<8 ? namelen : 8);\n  memset(buf_ptr+78, ' ', 10);\n  if (namelen>8) memcpy(buf_ptr+78,nbuf+i+8,namelen-8);")
s=s[:a]+part+s[b:]
# Original host stdin may be NUL in a headless run. It represents guest CON,
# whereas an actual guest OPEN/DUP2 disk handle must retain its disk type.
s=s.replace('        HANDLE handle=finfo[fno].host.handle;', '        if (finfo[fno].is_console) return finfo[fno].mode==0 ? 0x80C1 : 0x80C2;\n        HANDLE handle=finfo[fno].host.handle;',1)
# CHGDRV success returns the available drive count (> requested index).
# Returning the selected index is precisely Human68k's failure convention.
a=s.index('    case 0x0E: /* CHGDRV */');b=s.index('    case 0x0F:',a)
s=s[:a]+'''    case 0x0E: /* CHGDRV */
      srt = (UWord)mem_get(stack_adr, S_WORD) & 0xff;
#ifdef _WIN32
      {
        char drive[3]={(char)('A'+srt),':',0};
        rd[0]=(srt<26 && SetCurrentDirectoryA(drive)) ? 26 : srt;
      }
#else
      {
        int current;
        dos_setdrive(srt+1,&current);
        dos_getdrive(&current);
        rd[0]=(current==srt+1) ? 26 : srt;
      }
#endif
      break;
'''+s[b:]
p.write_text(s,encoding="utf-8")
# CMPA always compares 32 bits, after sign-extending a word source.
cpu=dst/'src/line_b.c'
cpu_text=cpu.read_text(encoding='utf-8')
a=cpu_text.index('static bool Cmpa(')
b=cpu_text.index('static bool Cmpm(',a)
part=cpu_text[a:b]
assert 'cmp_conditions(src_data, old, ans, size);' in part
part=part.replace('cmp_conditions(src_data, old, ans, size);','cmp_conditions(src_data, old, ans, S_LONG);')
cpu.write_text(cpu_text[:a]+part+cpu_text[b:],encoding='utf-8')
host=dst/'src/host_win32.c'
host_text=host.read_text(encoding='utf-8')
host_text=host_text.replace('  HostFileInfoMember hostfile = {fileno_to_handle(fileno)};', "  HANDLE original=fileno_to_handle(fileno), owned=NULL;\n  if (original && original!=INVALID_HANDLE_VALUE)\n    DuplicateHandle(GetCurrentProcess(),original,GetCurrentProcess(),&owned,0,FALSE,DUPLICATE_SAME_ACCESS);\n  HostFileInfoMember hostfile = {owned};")
host.write_text(host_text,encoding='utf-8')
h=dst/'src/run68.h';ht=h.read_text(encoding='utf8').replace('  bool is_opened;', '  bool is_opened;\n  bool is_console;');h.write_text(ht,encoding='utf8')
# Match Newlib OPEN_MAX and the documented FILES=64 guest configuration.
ht=h.read_text(encoding='utf8').replace('#define FILE_MAX 20', '#define FILE_MAX 64');h.write_text(ht,encoding='utf8')
f=dst/'src/dos_file.c';ft=f.read_text(encoding='utf8').replace('  f->is_opened = false;', '  f->is_opened = false;\n  f->is_console = false;').replace('  f->is_opened = true;', '  f->is_opened = true;\n  f->is_console = false;');f.write_text(ft,encoding='utf8')
f=dst/'src/run68.c';ft=f.read_text(encoding='utf8').replace('  SetFinfo(fileno, hostfile, mode, 0);','  SetFinfo(fileno, hostfile, mode, 0)->is_console=true;');f.write_text(ft,encoding='utf8')
# Reuse the official CMake source list, with the Windows-specific sources.
cm=(up/'CMakeLists.txt').read_text(encoding="utf-8")
names=re.findall(r'^\s+(src/[\w-]+\.c)',cm,re.M)
cmd=[str((root/'../../tools/msys64/mingw64/bin/gcc.exe').resolve()),'-std=gnu11','-O2','-funsigned-char','-finput-charset=UTF-8','-fexec-charset=CP932','-Wno-incompatible-pointer-types',*[str(dst/n) for n in names],'-lshlwapi','-lm','-static-libgcc','-o',str(pathlib.Path(os.environ.get('X68_RUN68_OUTPUT',str(root/'tools'/'run68.exe'))))]
(root/'tools').mkdir(exist_ok=True)
subprocess.run(cmd,check=True)
commit=source_commit(up)
(root/'tools'/'run68-source.json').write_text(json.dumps({'repository':'https://github.com/kg68k/run68x','commit':commit,'changes':['DOS WRITE length=0 truncates at current offset','DOS_FILES/NFILES basename and extension fields plus search handle cleanup','CMPA.W computes longword flags after sign extension','DOS EXEC saves parent registers and independently duplicated descriptor tables','DOS_DUP/DUP2/CLOSE support standard handles; ALLCLOSE preserves standard descriptors, EXEC exit releases their private copies','IOCTRL preserves guest CON through DUP/EXEC and identifies redirected disk/pipe/NUL handles','NAMESTS preserves explicit/current drive and supports 18-byte basenames','CHGDRV returns available drive count on success, not the selected index'],'license':'GPL-2.0-or-later'},indent=2)+'\n')
(root/'tools'/'run68-truncate.patch').write_text(''.join(difflib.unified_diff((up/'src/doscall.c').read_text(encoding='utf-8').splitlines(True),s.splitlines(True),fromfile='a/src/doscall.c',tofile='b/src/doscall.c')),encoding='utf-8')
patch=''
for name in ['doscall.c','line_b.c','host_win32.c','run68.h','run68.c','dos_file.c']:
    patch+=''.join(difflib.unified_diff((up/'src'/name).read_text(encoding='utf-8').splitlines(True),(dst/'src'/name).read_text(encoding='utf-8').splitlines(True),fromfile='a/src/'+name,tofile='b/src/'+name))
(root/'tools/run68-compat.patch').write_text(patch,encoding='utf-8')
shutil.copyfile(up/'LICENCE',root/'tools'/'run68-LICENCE')
