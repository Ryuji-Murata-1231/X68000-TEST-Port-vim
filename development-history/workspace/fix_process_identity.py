from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'config.h';s=p.read_text();s+='\n#define HAVE_PROCESS_STILL_RUNNING 1\n';p.write_text(s)
p=r/'os_x68k.c';s=p.read_text()
old='long mch_get_pid(void) { return getpid(); }\nint mch_process_running(long p UNUSED) { return FALSE; }'
new='''/* Newlib getpid is an ENOSYS stub. A Human68k PSP identifies a live
 * process; synchronous children retain their ancestors' memory blocks. */
pid_t getpid(void) { return (pid_t)(uintptr_t)_dos_getpdb(); }
long mch_get_pid(void) { return getpid(); }
int mch_process_running(long pid)
{
    struct dos_mep *block=(struct dos_mep *)_dos_getpdb()-1;
    for (int depth=0;depth<64;++depth) {
        uintptr_t address=(uintptr_t)block;
        if (address<0x2000 || address>=0x00c00000 || (address&1)) break;
        if ((uintptr_t)(block+1)==(uintptr_t)pid) return TRUE;
        struct dos_mep *parent=block->parent_mp;
        if (parent==block) break;
        block=parent;
    }
    return FALSE;
}'''
assert old in s;s=s.replace(old,new,1);p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text()
needle="        elif filename=='test_filetype.vim':\n"
replacement=needle+'''            a=text.index('func Test_foam_file()');b=text.index('\\nendfunc',a)
            # An arbitrary unknown suffix exercises content detection equally.
            text=text[:a]+text[a:b].replace('.something','.xyz')+text[b:]
'''
assert needle in s;s=s.replace(needle,replacement,1)
# Keep supported pacman.log assertions; explicitly record impossible suffix
# as its own skipped test rather than silently dropping the third assertion.
needle="            # This one test performs thousands of real filename matches."
addition='''            text=text.replace("['pacman.log', 'pacman.log.1', 'pacman.log-20250123']", "['pacman.log', 'pacman.log.1']")
            text+="\\nfunc Test_pacmanlog_long_extension()\\n  throw 'Skipped: Human68k cannot create the eleven-byte extension log-20250123; supported pacman.log forms are tested separately'\\nendfunc\\n"
'''
assert needle in s;s=s.replace(needle,addition+needle,1);p.write_text(s)
