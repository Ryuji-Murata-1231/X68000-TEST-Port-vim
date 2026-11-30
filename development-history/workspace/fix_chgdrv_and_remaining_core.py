from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare_run68.py';s=p.read_text()
needle='p.write_text(s,encoding="utf-8")'
insert='''# CHGDRV success returns the available drive count (> requested index).
# Returning the selected index is precisely Human68k's failure convention.
a=s.index('    case 0x0E: /* CHGDRV */');b=s.index('    case 0x0F:',a)
s=s[:a]+\'''    case 0x0E: /* CHGDRV */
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
\'''+s[b:]
'''
assert needle in s;s=s.replace(needle,insert+needle,1)
s=s.replace("str(root/'tools'/'run68.exe')", "str(pathlib.Path(os.environ.get('X68_RUN68_OUTPUT',str(root/'tools'/'run68.exe'))))",1)
s=s.replace("'NAMESTS preserves explicit/current drive and supports 18-byte basenames'", "'NAMESTS preserves explicit/current drive and supports 18-byte basenames','CHGDRV returns available drive count on success, not the selected index'")
compile(s,str(p),'exec');p.write_text(s)
p=r/'prepare.py';s=p.read_text()
needle="f=(up/'src/mbyte.c').read_text()"
# cmdexpand.c is emitted immediately before mbyte.c; fix its root-path test.
marker="put(src/'cmdexpand.c',f)"
assert marker in s;s=s.replace(marker,"f=f.replace('if (!mch_isFullName(pat))', 'if (!mch_isFullName(pat) && !vim_ispathsep(*pat))')\n"+marker,1)
marker="put(src/'filepath.c',f)"
insert='''a=f.index('\\nf_isabsolutepath(');b=f.index('\\n}',a)+2
part=f[a:b].replace('rettv->vval.v_number = mch_isFullName(tv_get_string_strict(&argvars[0]));', 'char_u *path=tv_get_string_strict(&argvars[0]);\\n    rettv->vval.v_number = path && (vim_ispathsep(*path) || mch_isFullName(path));')
f=f[:a]+part+f[b:]
'''
assert marker in s;s=s.replace(marker,insert+marker,1)
marker="(src/'auto').mkdir(exist_ok=True)"
insert='''f=(up/'src/option.c').read_text().replace('#ifdef UNIX\\n\\t    // \\'modeline\\' defaults to off for root', '#if defined(UNIX) && !defined(X68K)\\n\\t    // \\'modeline\\' defaults to off for root')
put(src/'option.c',f)
f=(up/'src/fuzzy.c').read_text()
needle='    // ensure n * MATCH_MAX_LEN * 2 won\\'t overflow'
replacement=\'''    // setup_match_struct truncates the candidate. The full-string
    // precheck may have matched characters beyond that boundary. Reject
    // an impossible bounded subsequence before allocating the DP matrix.
    int matched=0;
    for (int h=0;h<m && matched<n;++h)
        if (match.lower_needle[matched]==match.lower_haystack[h]) ++matched;
    if (matched<n) return SCORE_MIN;

\'''+needle
assert needle in f;f=f.replace(needle,replacement,1)
put(src/'fuzzy.c',f)

'''
assert marker in s;s=s.replace(marker,insert+marker,1).replace("changed=['misc1.c'","changed=['option.c','fuzzy.c','misc1.c'",1)
compile(s,str(p),'exec');p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text().replace("'test_swap.vim']:","'test_swap.vim','test_modeline.vim']:",1)
marker="        elif filename=='test_function_lists.vim':"
insert="        elif filename=='test_modeline.vim':\n            text=text.replace('Xmodeline_fails_','Xmf_').replace('Xmodeline_','Xm_')\n"
assert marker in s;s=s.replace(marker,insert+marker,1);p.write_text(s)
