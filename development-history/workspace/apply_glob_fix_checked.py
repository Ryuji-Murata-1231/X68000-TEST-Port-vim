from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/os_x68k.c');s=p.read_text()
a="    for (q=copy; *q; MB_PTR_ADV(q)) if (*q=='\\\\') *q='/';"
b="    for (q=copy; *q; MB_PTR_ADV(q))\n        if (*q=='\\\\' && q[1] != '+'\n                && (vim_isfilec(q[1]) || q[1]=='*' || q[1]=='?'))\n            *q='/';"
assert a in s;s=s.replace(a,b,1)
a='int mch_has_wildcard(char_u *p) { return mch_has_exp_wildcard(p) || vim_strpbrk(p,(char_u *)"$`~")!=NULL; }'
b='''int mch_has_wildcard(char_u *p)
{
    for (; *p; MB_PTR_ADV(p))
        if (vim_strchr((char_u *)"*?[{`$",*p) || (*p=='~' && p[1])) return TRUE;
    return FALSE;
}'''
assert a in s;s=s.replace(a,b,1);p.write_text(s)
