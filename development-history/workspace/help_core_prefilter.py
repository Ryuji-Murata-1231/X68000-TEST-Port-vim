from pathlib import Path
p=Path('E:/X68_DEV/projects/vim');t=p/'prepare.py';s=t.read_text()
needle="    f=f.replace('*timeout_flag', 'x68_timeout_expired(timeout_flag)') if filename != 'regexp.c' else f"
assert needle in s
s=s.replace("    re_flags &= ~RE_X68_FILE;\\n\\n", "\\n")
insert='''    if filename=='regexp_bt.c':
        # The existing mandatory-literal walk is also useful for compact BT
        # syntax regexps with zero-width prefixes (e.g. ^.*\\\\~$). It follows
        # only the main next-chain, skipping optional/alternative operands.
        f=f.replace('if ((flags & SPSTART || OP(scan) == BOW || OP(scan) == EOW)',
                    'if (((re_flags & RE_X68_FILE) || flags & SPSTART || OP(scan) == BOW || OP(scan) == EOW)')
'''
s=s.replace(needle,insert+needle);t.write_text(s)
assert 're_flags &= ~RE_X68_FILE' not in s
