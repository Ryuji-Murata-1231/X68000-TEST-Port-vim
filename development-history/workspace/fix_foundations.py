from pathlib import Path

r=Path('E:/X68_DEV/projects/vim')
p=r/'config.h'
s=p.read_text()
if '#define WORDS_BIGENDIAN 1' not in s:
    s=s.replace('#define X68K 1','#define X68K 1\n#define WORDS_BIGENDIAN 1')
p.write_text(s)
p=r/'prepare.py'
s=p.read_text()
anchor="f=(up/'src/version.c').read_text()"
block="""# Human68k reuses Unix common code but is not a POSIX OS.
f=(up/'src/evalfunc.c').read_text()
f=f.replace('{\"unix\",\\n#ifdef UNIX', '{\"unix\",\\n#if defined(UNIX) && !defined(X68K)')
f=f.replace('{\"iconv\",', '{\"human68k\",\\n#ifdef X68K\\n        1\\n#else\\n        0\\n#endif\\n        },\\n        {\"iconv\",', 1)
put(src/'evalfunc.c',f)
"""
if "put(src/'evalfunc.c',f)" not in s:
    s=s.replace(anchor,block+anchor)
    s=s.replace("changed=['vim.h'","changed=['evalfunc.c','vim.h'")
p.write_text(s)

p=r/'prepare_run68.py'
s=p.read_text()
anchor='p.write_text(s,encoding="utf-8")'
block=r'''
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
'''
if 'static void SetFilesName' not in s:
    s=s.replace(anchor,block+'\n'+anchor)
p.write_text(s)
print('Updated endian/OS feature settings and DOS_FILES metadata')
