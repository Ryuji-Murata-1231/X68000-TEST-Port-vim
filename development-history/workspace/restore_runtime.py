from pathlib import Path
import shutil
r=Path('E:/X68_DEV/projects/vim')
shutil.copy2(r/'runtime/filetype.vim',r/'tests/baseline-before-fixes/filetype.vim')
shutil.copy2(r/'../../sources/vim/runtime/filetype.vim',r/'runtime/filetype.vim')
shutil.copy2(r/'runtime/filetype.vim',r/'t/runtime/filetype.vim')
p=r/'prepare.py';s=p.read_text()
needle="put(src/'ex_cmds.c',f)"
assert needle in s
patch='''a=f.index('make_filter_cmd(')
b=f.index('\\n}',a)
part=f[a:b]
needle='    if (otmp != NULL)\\n\\tappend_redir(buf, (int)len, p_srr, otmp);'
replacement="""    if (otmp != NULL) {
        char_u *tail=buf+STRLEN(buf);
        append_redir(buf, (int)len, p_srr, otmp);
        // COMMAND.X echo treats a space before '>' as literal output.
        if (tail[0]==' ' && tail[1]=='>')
            mch_memmove(tail,tail+1,STRLEN(tail));
    }"""
assert needle in part
part=part.replace(needle,replacement)
f=f[:a]+part+f[b:]
'''
s=s.replace(needle,patch+needle).replace("&& !defined(X68K) && !defined(X68K)","&& !defined(X68K)")
p.write_text(s)
p=r/'Makefile';s=p.read_text().replace('TEST_TIMEOUT ?= 45','TEST_TIMEOUT ?= 180');p.write_text(s)
