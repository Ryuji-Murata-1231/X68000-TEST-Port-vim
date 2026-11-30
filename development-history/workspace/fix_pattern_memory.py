from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text()
s=s.replace("f=f.replace('    // reg_iswordc() uses rex.reg_buf', '    if (regexp_engine == AUTOMATIC_ENGINE && enc_dbcs)\\n        regexp_engine = BACKTRACKING_ENGINE;\\n\\n    // reg_iswordc() uses rex.reg_buf')", "f=f.replace('    // reg_iswordc() uses rex.reg_buf', '    if (regexp_engine == AUTOMATIC_ENGINE && (enc_dbcs || (re_flags & RE_X68_FILE)))\\n        regexp_engine = BACKTRACKING_ENGINE;\\n    re_flags &= ~RE_X68_FILE;\\n\\n    // reg_iswordc() uses rex.reg_buf')")
marker="# COMMAND.X uses DOS quoting"
s=s.replace(marker,"""# File-name autocommands keep thousands of regexps resident. The upstream
# backtracking engine uses much less memory for these short glob patterns.
f=(up/'src/autocmd.c').read_text().replace('vim_regcomp(reg_pat, RE_MAGIC)', 'vim_regcomp(reg_pat, RE_MAGIC | RE_X68_FILE)')
put(src/'autocmd.c',f)
"""+marker,1)
s=s.replace("changed=['ex_docmd.c'", "changed=['autocmd.c','ex_docmd.c'")
p.write_text(s)
p=r/'os_x68k.h';s=p.read_text();s+='\n#define RE_X68_FILE 0x1000 /* private regexp compilation hint */\n';p.write_text(s)
p=r/'os_x68k.c';s=p.read_text()
needle='    memcpy(path,name,len+1);'
s=s.replace(needle,'''    /* DOS_FILES enumerates directory entries; the volume root has no
     * parent entry. Test drive validity through DOS_CURDIR instead. */
    const char *tail=name;
    int drive=0;
    if (ASCII_ISALPHA(tail[0]) && tail[1]==':') {
        drive=TOUPPER_ASC(tail[0])-'A'+1; tail+=2;
    }
    if ((*tail=='/' || *tail=='\\\\') && (tail[1]==0
                || (tail[1]=='.' && tail[2]==0))) {
        char current[256];
        int rc=_dos_curdir(drive,current);
        if (rc<0) { errno=ENOENT; return -1; }
        memset(result,0,sizeof *result);
        result->st_mode=S_IFDIR|0777;
        return 0;
    }
'''+needle,1)
p.write_text(s)
