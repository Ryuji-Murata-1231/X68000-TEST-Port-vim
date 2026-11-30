from pathlib import Path
r=Path('/e/X68_DEV/projects/vim');p=r/'os_x68k.c';s=p.read_text();old='int mch_get_shellsize(void) { Columns=96; Rows=31; return OK; }'
new='''int mch_get_shellsize(void)
{
    static int initialized;
    if (!initialized) { Columns=96; Rows=31; initialized=TRUE; }
    /* Human68k has no resize notification. Keep explicit :set dimensions
     * when returning from a shell or checking the terminal again. */
    return OK;
}'''
assert old in s;s=s.replace(old,new);p.write_text(s)
p=r/'prepare.py';s=p.read_text();marker="put(src/'evalfunc.c',f)"
insert="""a=f.index('\\ninit_srand('); b=f.index('\\n}',a)+2
part=f[a:b].replace('*x ^= mch_get_pid();', '''*x ^= mch_get_pid();
#ifdef X68K
        // IOCS has 10 ms resolution. Distinguish repeated no-argument seeds
        // within one tick; this is the existing non-cryptographic fallback.
        static UINT32_T seed_sequence;
        *x ^= ++seed_sequence * 0x9e3779b9U;
#endif''')
f=f[:a]+part+f[b:]
"""
assert marker in s;s=s.replace(marker,insert+marker,1);p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text().replace('winpath(WORK/\'src\')+"\'",','winpath(WORK/\'src\').replace(\'/\',chr(92))+"\'",');p.write_text(s)
import shutil
shutil.copy2('/c/Users/gunda/Documents/ChatGPT/X68000_TEST_vim/layout_probe.c',r/'tests/layout_probe.c')
