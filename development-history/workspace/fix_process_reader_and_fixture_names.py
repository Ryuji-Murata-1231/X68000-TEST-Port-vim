from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'os_x68k.c';s=p.read_text()
a=s.index('int mch_process_running(long pid)');b=s.index('\nint mch_dirname',a)
s=s[:a]+'''int mch_process_running(long pid)
{
    uintptr_t block=(uintptr_t)_dos_getpdb()-sizeof(struct dos_mep);
    if (pid<=0 || pid>=0x00c00000) return FALSE;
    for (int depth=0;depth<64;++depth) {
        if (block<0x2000 || block>=0x00c00000-16 || (block&1)) break;
        if (block+16==(uintptr_t)pid) return TRUE;
        /* Ancestors can include Human68k's supervisor-only OS block.
         * IOCS reads it legally, rather than dereferencing protected RAM. */
        uintptr_t end=(uintptr_t)_iocs_b_lpeek((void *)(block+8));
        if (end<=block+16 || end>0x00c00000) break;
        uintptr_t parent=(uintptr_t)_iocs_b_lpeek((void *)(block+4)) & 0x00ffffff;
        if (parent==block) break;
        block=parent;
    }
    return FALSE;
}
'''+s[b:];p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text().replace("'test_spellfile.vim']:","'test_spellfile.vim','test_function_lists.vim','test_user_func.vim','test_tagjump.vim','test_swap.vim']:",1)
needle="        elif filename=='test_spellfile.vim':"
insert='''        elif filename=='test_function_lists.vim':
            for old,new in [('Xsorted_current_global_functions','Xsort_cur'),('Xsorted_global_functions','Xsort_glob')]:
                text=text.replace(old,new)
        elif filename=='test_user_func.vim':
            text=text.replace('XdeferQuitallAutocmd','XdeferAutocmd')
        elif filename=='test_tagjump.vim':
            a=text.index('func Test_stag_close_window_on_error()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace('  new | only', "  let &directory='.'\\n  new | only").replace('.Xfile.swp','Xfile.swp')
            text=text[:a]+part+text[b:]
        elif filename=='test_swap.vim':
            text=text.replace("assert_match('Xswapinfo',", "assert_match('Xswapinf',")
'''
assert needle in s;s=s.replace(needle,insert+needle,1);p.write_text(s)
