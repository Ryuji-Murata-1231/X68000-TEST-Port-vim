from pathlib import Path
p=Path('E:/X68_DEV/projects/vim');t=p/'prepare.py';s=t.read_text()
needle="    if filename=='regexp_bt.c':"
insert='''    if filename=='regexp.c':
        # Do not decode UTF-8 or call a length function per ASCII byte when
        # searching case-insensitively in a DBCS buffer. Preserve trail bytes.
        marker='    if (has_mbyte)\\n    {\\n\\tfor (p = s; *p != NUL; p += (*mb_ptr2len)(p))'
        pos=f.index('\\ncstrchr(char_u *s, int c)')
        head=f[:pos]; tail=f[pos:]
        tail=tail.replace(marker, '    if (enc_dbcs)\\n    {\\n        for (p=s; *p != NUL; p += MB_BYTE2LEN(*p) == 2 && p[1] != NUL ? 2 : 1)\\n            if (*p == c || *p == cc)\\n                return p;\\n    }\\n    else '+marker.lstrip(),1)
        f=head+tail
'''
assert needle in s;s=s.replace(needle,insert+needle,1)
needle="f=(up/'src/strings.c').read_text()"
insert='''f=f.replace('    p = string;\\n', '''+'"""'+'''    p = string;
    // CP932 ASCII searches dominate syntax scanning. Inline the DBCS table
    // instead of calling mb_ptr2len for each byte; never inspect a trail byte.
    if (enc_dbcs && c > 0 && c <= 255)
    {
        while ((b = *p) != NUL)
        {
            if (b == c) return p;
            if (b < 0x80) ++p;
            else p += MB_BYTE2LEN(b) == 2 && p[1] != NUL ? 2 : 1;
        }
        return NULL;
    }
'''+ '"""'+''',1)
'''
assert needle in s;s=s.replace(needle,needle+'\n'+insert,1)
t.write_bytes(s.encode('utf-8'))
