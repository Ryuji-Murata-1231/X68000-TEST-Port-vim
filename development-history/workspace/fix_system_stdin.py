from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'os_x68k.c';s=p.read_text();old='    capture_input=input; capture_output=output;';new='''    /* system() must not lend the editor's console to its child. In the
     * absence of explicit input, match the upstream null-input behavior. */
    capture_input=input ? input : ((flags & SHELL_EXPAND) ? (char_u *)"NUL" : NULL);
    capture_output=output;''';assert old in s;s=s.replace(old,new);p.write_text(s)
print('system child stdin defaults to NUL')
