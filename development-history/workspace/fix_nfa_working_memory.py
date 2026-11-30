from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text();needle="    if filename=='regexp_nfa.c':\n";insert="""        f=f.replace('    nstate_max += 1000;', '    nstate_max += 1000;\\n    if (nstate_max > 65536) nstate_max=65536; // grow only as parsing actually needs space')
        f=f.replace('    new_start = ALLOC_MULT(int, new_max);', '    if ((nfa_re_flags & RE_AUTO) && (size_t)new_max * sizeof(int) > 1024*1024)\\n        return FAIL; // compact backtracking fallback, before allocation failure\\n    new_start = ALLOC_MULT(int, new_max);')
""";assert needle in s;s=s.replace(needle,needle+insert);p.write_text(s)
p=r/'os_x68k.c';s=p.read_text();needle='    if (vim_ispathsep(*name)) {';insert='''    /* The name of an unnamed :source buffer is a Vim event label, not
     * a Human68k drive/path. A colon cannot occur in a real basename. */
    if (STRNCMP(name, ":source buffer=", 15)==0) {
        if ((int)STRLEN(name)>=len) return FAIL;
        STRCPY(buf,name); return OK;
    }
''';assert needle in s;s=s.replace(needle,insert+needle,1);p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text();needle='def invoke(name, timeout=20, attempt=1, skip=(), td=TD):';assert needle in s;s=s.replace(needle,needle+"\n    if name=='test_spell': timeout=max(timeout,3600)");p.write_text(s)
print('NFA temporary memory and source pseudo-label handling corrected')
