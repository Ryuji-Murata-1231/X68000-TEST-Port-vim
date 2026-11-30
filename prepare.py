#!/usr/bin/env python3
from source_commit import source_commit
"""Build private source tree without changing downloaded upstream sources."""
import pathlib, shutil, re, subprocess, json, difflib
def put(path, text):
    if not path.exists() or path.read_text() != text:
        path.write_text(text)
root=pathlib.Path(__file__).resolve().parent
up=(root/'../../sources/vim').resolve()
build=root/'build'
if not (build/'src/vim.h').exists():
    build.mkdir(exist_ok=True)
    shutil.copytree(up/'src',build/'src',dirs_exist_ok=True)
src=build/'src'
v=(up/'src/vim.h').read_text()
pos=v.index('\n',v.index('# include "os_unix.h"'))
v=v[:pos]+'\n# ifdef X68K\n#  include "os_x68k.h"\n# endif'+v[pos:]
v=v.replace('#ifdef __CYGWIN__\n# define O_EXTRA', '#if defined(__CYGWIN__) || defined(X68K)\n# define O_EXTRA')
v=v.replace('# define mch_open(n, m, p)\topen((n), (m), (p))', '# define mch_open(n, m, p) open((n), (m)|O_BINARY, (p))')
v=v.replace('# define mch_fopen(n, p)\tfopen((n), (p))', '# define mch_fopen(n, p) x68_fopen((n), (p))')
put(src/'vim.h',v)
t=(up/'src/term.c').read_text()
x=r'''static tcap_entry_T builtin_x68k[] = {
    {(int)KS_CE, "\033[K"}, {(int)KS_CL, "\033[H\033[2J"},
    {(int)KS_CM, "\033[%i%d;%dH"}, {(int)KS_ME, "\033[0m"},
    {(int)KS_MR, "\033[7m"}, {(int)KS_MD, "\033[1m"},
    {(int)KS_MS, "y"}, {(int)KS_LE, "\b"},
    {(int)KS_CCO, "8"}, {(int)KS_CAF, "\033[3%dm"},
    {(int)KS_CAB, "\033[4%dm"}, {(int)KS_OP, "\033[0m"},
    /* Human68k: >5h hides, >5l shows (opposite of DEC ?25h/l). */
    {(int)KS_VI, "\033[>5h"}, {(int)KS_VE, "\033[>5l"},
    {K_UP, "\033[A"}, {K_DOWN, "\033[B"},
    {K_RIGHT, "\033[C"}, {K_LEFT, "\033[D"},
    {K_BS, "\010"}, {K_DEL, "\177"}, {K_S_TAB, "\033[Z"},
    {(int)KS_NAME, NULL}
};
'''
t=t.replace('static tcap_entry_T builtin_ansi[] = {',x+'static tcap_entry_T builtin_ansi[] = {')
t=t.replace('builtin_tcap_T builtin_terminals[] = {','builtin_tcap_T builtin_terminals[] = {\n#ifdef X68K\n    {"x68k", builtin_x68k},\n#endif')
t=t.replace('# define DEFAULT_TERM\t(char_u *)"ansi"','# ifdef X68K\n#  define DEFAULT_TERM (char_u *)"x68k"\n# else\n#  define DEFAULT_TERM (char_u *)"ansi"\n# endif')
put(src/'term.c',t)
f=(up/'src/cmdexpand.c').read_text().replace('#if defined(MSWIN)', '#if defined(MSWIN) || defined(X68K)')
f=f.replace('if (!mch_isFullName(pat))', 'if (!mch_isFullName(pat) && !vim_ispathsep(*pat))')
put(src/'cmdexpand.c',f)
f=(up/'src/mbyte.c').read_text().replace('enc_locale(void)\n{', 'enc_locale(void)\n{\n#ifdef X68K\n    return enc_canonize((char_u *)"cp932");\n#endif')
f=f.replace('#if defined(MSWIN) || defined(WIN32UNIX)\n\t    // enc_dbcs', '#if defined(X68K)\n            n = enc_dbcs == DBCS_JPN\n                ? (((i >= 0x81 && i <= 0x9f) || (i >= 0xe0 && i <= 0xfc)) ? 2 : 1)\n                : ((i & 0x80) ? 2 : 1);\n#elif defined(MSWIN) || defined(WIN32UNIX)\n\t    // enc_dbcs')
put(src/'mbyte.c',f)

# Human68k has no inode identities: compare canonical names instead.
f=(up/'src/fileio.c').read_text().replace('#ifdef UNIX\n    {\n\tstat_T\tst_to;', '#if defined(UNIX) && !defined(X68K)\n    {\n\tstat_T\tst_to;')
a=f.index('\nbuf_modname('); b=f.index('\n}',a)+2
part=f[a:b].replace('    extlen = (int)STRLEN(ext);', '''    extlen = (int)STRLEN(ext);
    if (shortname && fname!=NULL) {
        char_u *tail=gettail(fname);
        if (tail[0]=='h' && STRLEN(tail)==17) {
            int i;
            for (i=1;i<17;++i)
                if (!((tail[i]>='0' && tail[i]<='9') || (tail[i]>='a' && tail[i]<='f'))) break;
            if (i==17) shortname=FALSE; // generated native 18+3-safe name
        }
    }''',1)
# ptrlen is relative to the basename, not the complete path. With an
# absolute path the upstream subtraction mixed those coordinate systems,
# allowing e.g. OUT.TXT~ (four extension bytes) on Human68k.
needle='ptrlen - (e - retval)'
assert part.count(needle)==1
part=part.replace(needle, 'ptrlen - (e - ptr)', 1)
f=f[:a]+part+f[b:]
f=f.replace('vim_rename(char_u *from, char_u *to)\n{', '''vim_rename(char_u *from, char_u *to)
{
#ifdef X68K
    // Human68k has no inode IDs. Resolve ./ spelling before deleting a
    // destination that may be the source itself; preserve case-only rename.
    char_u *full_from=FullName_save(from,FALSE);
    char_u *full_to=FullName_save(to,FALSE);
    int same=full_from && full_to && fnamecmp(full_from,full_to)==0
        && STRCMP(gettail(from),gettail(to))==0;
    vim_free(full_from); vim_free(full_to);
    if (same) return 0;
#endif''',1)
put(src/'fileio.c',f)
f=(up/'src/bufwrite.c').read_text().replace('if (st_new.st_dev == st_old.st_dev\n\t\t\t\t\t    && st_new.st_ino == st_old.st_ino)', 'if (fnamecmp(backup, fname) == 0)')
put(src/'bufwrite.c',f)
f=(up/'src/buffer.c').read_text().replace('return (buf->b_dev_valid', 'return (FALSE /* Human68k has no inode identity */ && buf->b_dev_valid')
put(src/'buffer.c',f)
f=(up/'src/filepath.c').read_text().replace('if (st1.st_dev == st2.st_dev && st1.st_ino == st2.st_ino)', 'if (vim_FullName(exp1, full1, MAXPATHL, FALSE) == OK\n        && vim_FullName(s2, full2, MAXPATHL, FALSE) == OK\n        && fnamecmp(full1, full2) == 0)')
f=f.replace('get_past_head(char_u *path)\n{', 'get_past_head(char_u *path)\n{')
a=f.index('get_past_head(char_u *path)')
b=f.index('vim_ispathsep(int c)',a)
f=f[:a]+f[a:b].replace('#if defined(MSWIN)', '#if defined(MSWIN) || defined(X68K)')+f[b:]
f=f.replace('vim_ispathsep(int c)\n{\n#ifdef UNIX', 'vim_ispathsep(int c)\n{\n#if defined(UNIX) && !defined(X68K)')
a=f.index('\nf_isabsolutepath(');b=f.index('\n}',a)+2
part=f[a:b].replace('rettv->vval.v_number = mch_isFullName(tv_get_string_strict(&argvars[0]));', 'char_u *path=tv_get_string_strict(&argvars[0]);\n    rettv->vval.v_number = path && (vim_ispathsep(*path) || mch_isFullName(path));')
f=f[:a]+part+f[b:]
f=f.replace('#ifdef UNIX\n\t\t/*\n\t\t * On Unix, if expand_env()', '#if defined(UNIX) && !defined(X68K)\n\t\t/*\n\t\t * On Unix, if expand_env()')
f=f.replace('rettv->vval.v_string = vim_tempname(x, FALSE);', 'rettv->vval.v_string = vim_tempname(x, FALSE);\n    if (rettv->vval.v_string) slash_adjust(rettv->vval.v_string);')
put(src/'filepath.c',f)
f=(up/'src/findfile.c').read_text().replace('# ifdef UNIX\n    // Posix says', '# if defined(UNIX) && !defined(X68K)\n    // Posix says')
# Human68k has no device/inode identity, including visited-directory caches.
f=re.sub(r'#(\s*)ifdef UNIX', r'#\1if defined(UNIX) && !defined(X68K)', f)
put(src/'findfile.c',f)
f=(up/'src/memline.c').read_text().replace('if (mch_fstat(f1, &s1) != -1', 'if (FALSE /* no inode identities on Human68k */ && mch_fstat(f1, &s1) != -1')
a=f.index('\nfindswapname(')
b=f.index('\n}',a)+2
part=f[a:b].replace('#if !defined(UNIX)', '#if !defined(UNIX) || defined(X68K)')
part=part.replace('# ifdef MSWIN','# if defined(MSWIN) || defined(X68K)').replace('#ifdef MSWIN','#if defined(MSWIN) || defined(X68K)')
f=f[:a]+part+f[b:]
a=f.index('\nmakeswapname('); b=f.index('\n}',a)+2
part=f[a:b].replace('    char_u\t*fname_res = fname;', '    char_u\t*fname_res = fname != NULL && path_with_url(fname) ? gettail(fname) : fname;')
f=f[:a]+part+f[b:]
a=f.index('\nget_file_in_dir('); b=f.index('\n}',a)+2
part=f[a:b].replace('#ifdef MSWIN','#if defined(MSWIN) || defined(X68K)')
part=part.replace("if (*t == ':')", "if (*t == ':' || (X68K && (*t < 32 || vim_strchr((char_u *)\"*?<>|\",*t)!=NULL)))")
f=f[:a]+part+f[b:]
a=f.index('\nmake_percent_swname('); b=f.index('\n}',a)+2
part=f[a:b]
begin=part.index('    for (p = fixed_fname.string;')
end=part.index('    // remove one trailing slash',begin)
part=part[:begin]+'''    char_u *compact=x68_path_hash_name(fixed_fname.string);
    vim_free(fixed_fname.string);
    if (compact==NULL) return NULL;
    fixed_fname.string=compact;
    fixed_fname.length=STRLEN(compact);

'''+part[end:]
f=f[:a]+part+f[b:]
put(src/'memline.c',f)
f=(up/'src/viminfo.c').read_text().replace('if (!shortname && st_new.st_dev == st_old.st_dev\n\t\t\t\t\t\t&& st_new.st_ino == st_old.st_ino)', 'if (!shortname && fnamecmp(tempname, fname) == 0)')
put(src/'viminfo.c',f)
f=(up/'src/session.c').read_text()
a=f.index('\nget_view_file(int c)'); b=f.index('\n}',a)+2
part=f[a:b]
begin=part.index('    sname = home_replace_save(')
part=part[:begin]+'''    char_u *compact=x68_path_hash_name(curbuf->b_ffname);
    if (compact==NULL) return NULL;
    retval=alloc(STRLEN(p_vdir)+24);
    if (retval!=NULL) {
        STRCPY(retval,p_vdir);
        add_pathsep(retval);
        vim_snprintf((char *)retval+STRLEN(retval),23,"%s%c.vim",compact,c ? c : 'd');
    }
    vim_free(compact);
    return retval;
}'''
# Remove declarations belonging to the original percent-encoding algorithm.
part=part.replace('    int\t\tlen = 0;\n','').replace('    char_u\t*p, *s;\n','').replace('    char_u\t*sname;\n','')
f=f[:a]+part+f[b:]
put(src/'session.c',f)
# Human68k reuses Unix common code but is not a POSIX OS.
f=(up/'src/evalfunc.c').read_text()
f=f.replace('#if !defined(USE_SYSTEM) && defined(UNIX)', '#if !defined(USE_SYSTEM) && defined(UNIX) && !defined(X68K)')
f=f.replace('{"unix",\n#ifdef UNIX', '{"unix",\n#if defined(UNIX) && !defined(X68K)')
f=f.replace('{"iconv",\n', '{"human68k",\n#ifdef X68K\n        1\n#else\n        0\n#endif\n        },\n        {"iconv",\n', 1)
a=f.index('\ninit_srand('); b=f.index('\n}',a)+2
part=f[a:b].replace('*x ^= mch_get_pid();', '''*x ^= mch_get_pid();
#ifdef X68K
        // IOCS has 10 ms resolution. Distinguish repeated no-argument seeds
        // within one tick; this is the existing non-cryptographic fallback.
        static UINT32_T seed_sequence;
        *x ^= x68_seed_ticks();
        *x ^= ++seed_sequence * 0x9e3779b9U;
#endif''')
f=f[:a]+part+f[b:]
put(src/'evalfunc.c',f)
# No POSIX interval signals: poll IOCS time at regexp timeout checkpoints.
for filename in ['regexp.c','regexp_bt.c','regexp_nfa.c']:
    f=(up/'src'/filename).read_text()
    if filename=='regexp.c':
        f=f.replace('    // reg_iswordc() uses rex.reg_buf', '    if (regexp_engine == AUTOMATIC_ENGINE && (enc_dbcs || (re_flags & RE_X68_FILE)))\n        regexp_engine = BACKTRACKING_ENGINE;\n\n    // reg_iswordc() uses rex.reg_buf')
    if filename=='regexp_nfa.c':
        f=f.replace('    nstate_max += 1000;', '    nstate_max += 1000;\n    if (nstate_max > 65536) nstate_max=65536; // grow only as parsing actually needs space')
        f=f.replace('    new_start = ALLOC_MULT(int, new_max);', '    if ((nfa_re_flags & RE_AUTO) && (size_t)new_max * sizeof(int) > 1024*1024)\n        return FAIL; // compact backtracking fallback, before allocation failure\n    new_start = ALLOC_MULT(int, new_max);')
        f=f.replace('    prog = alloc(prog_size);', '    if ((re_flags & RE_AUTO) && prog_size > 1024*1024)\n        goto fail; // retain the compact BT fallback before a huge NFA allocation\n    prog = alloc(prog_size);')
    if filename=='regexp.c':
        # Do not decode UTF-8 or call a length function per ASCII byte when
        # searching case-insensitively in a DBCS buffer. Preserve trail bytes.
        marker='    if (has_mbyte)\n    {\n\tfor (p = s; *p != NUL; p += (*mb_ptr2len)(p))'
        pos=f.index('\ncstrchr(char_u *s, int c)')
        head=f[:pos]; tail=f[pos:]
        tail=tail.replace(marker, '    if (enc_dbcs)\n    {\n        for (p=s; *p != NUL; p += MB_BYTE2LEN(*p) == 2 && p[1] != NUL ? 2 : 1)\n            if (*p == c || *p == cc)\n                return p;\n    }\n    else '+marker.lstrip(),1)
        f=head+tail
    if filename=='regexp.c':
        # Bound total syntax matching work, excluding slow console rendering.
        # All early recursion-error returns precede entry; NFA fallback remains
        # inside the same charged scope. Nested engine calls are charged once.
        for fname, rettype in [('vim_regexec_string','static int'),('vim_regexec_multi','long')]:
            a=f.index('\n'+fname+'('); b=f.index('\n}',a)+2
            part=f[a:b]
            part=part.replace('    regexec_T\trex_save;', '    regexec_T\trex_save;\n    int x68_charged;')
            part=part.replace('    rmp->regprog->re_in_use = TRUE;', '    x68_charged = x68_regexp_enter(timeout_flag);\n    rmp->regprog->re_in_use = TRUE;',1)
            part=part.replace('    return result', '    x68_regexp_leave(x68_charged);\n    return result')
            assert 'int x68_charged;' in part
            f=f[:a]+part+f[b:]
    if filename=='regexp_bt.c':
        # The existing mandatory-literal walk is also useful for compact BT
        # syntax regexps with zero-width prefixes (e.g. ^.*\\~$). It follows
        # only the main next-chain, skipping optional/alternative operands.
        f=f.replace('if ((flags & SPSTART || OP(scan) == BOW || OP(scan) == EOW)',
                    'if (((re_flags & RE_X68_FILE) || flags & SPSTART || OP(scan) == BOW || OP(scan) == EOW)')
    f=f.replace('*timeout_flag', 'x68_timeout_expired(timeout_flag)') if filename != 'regexp.c' else f
    put(src/filename,f)
# m68k aligns int to 2 bytes. jump_T.jump_where is at offset 4,
# whileloop_T.while_end is at offset 2: they cannot share a union write.
f=(up/'src/vim9cmds.c').read_text()
a=f.index('\ncompile_fill_jump_to_end('); b=f.index('\n}',a)+2
part=f[a:b].replace('isn->isn_arg.jump.jump_where = jump_where;', '''if (isn->isn_type == ISN_WHILE)
            isn->isn_arg.whileloop.while_end = jump_where;
        else if (isn->isn_type == ISN_FOR)
            isn->isn_arg.forloop.for_end = jump_where;
        else
            isn->isn_arg.jump.jump_where = jump_where;''')
f=f[:a]+part+f[b:]
put(src/'vim9cmds.c',f)
# File-name autocommands keep thousands of regexps resident. The upstream
# backtracking engine uses much less memory for these short glob patterns.
f=(up/'src/autocmd.c').read_text().replace('vim_regcomp(reg_pat, RE_MAGIC)', 'vim_regcomp(reg_pat, RE_MAGIC | RE_X68_FILE)')
put(src/'autocmd.c',f)
f=(up/'src/syntax.c').read_text().replace(', RE_MAGIC)', ', RE_MAGIC | RE_X68_FILE)')
put(src/'syntax.c',f)
# COMMAND.X uses DOS quoting and does not support POSIX subshell braces.
f=(up/'src/strings.c').read_text()
f=f.replace('    p = string;\n', """    p = string;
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
""",1)

a=f.index('vim_strsave_shellescape(')
b=f.index('\n}',a)+2
part=f[a:b].replace('#ifdef MSWIN','#if defined(MSWIN) || defined(X68K)')
part=part.replace('double_quotes = !powershell && !p_ssl;', 'double_quotes = !powershell;')
f=f[:a]+part+f[b:]
put(src/'strings.c',f)
f=(up/'src/ex_cmds.c').read_text()
a=f.index('find_pipe(')
guard=f.rfind('#if',0,a)
f=f[:guard]+f[guard:].replace('#if !defined(UNIX)', '#if !defined(UNIX) || defined(X68K)',1)
a=f.index('\nmake_filter_cmd(')
b=f.index('append_redir(',a)
# Include the complete function, whose only append_redir is near its end.
b=f.index('\n}',b)+2
part=f[a:b].replace('#ifdef UNIX','#if defined(UNIX) && !defined(X68K)').replace('#if defined(UNIX)','#if defined(UNIX) && !defined(X68K)')
f=f[:a]+part+f[b:]
a=f.index('\nmake_filter_cmd(')
b=f.index('\n}',a)
part=f[a:b]
needle='    if (otmp != NULL)\n\tappend_redir(buf, (int)len, p_srr, otmp);'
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
f=f.replace('cmd_buf = make_filter_cmd(cmd, itmp, otmp);', 'cmd_buf = vim_strsave(cmd);')
f=f.replace('if (call_shell(cmd_buf, SHELL_FILTER | SHELL_COOKED | shell_flags))', 'if (x68_call_shell_with_io(cmd_buf, itmp, otmp, SHELL_FILTER | SHELL_COOKED | shell_flags))')
put(src/'ex_cmds.c',f)
# Newlib provides the C/POSIX locale; no external locale program is needed.
f=(up/'src/ex_docmd.c').read_text()
a=f.index('\nex_cd('); b=f.index('\n}',a)+2
part=f[a:b].replace('#if !defined(UNIX) && !defined(VMS)', '#if (!defined(UNIX) && !defined(VMS)) || defined(X68K)')
f=f[:a]+part+f[b:]
put(src/'ex_docmd.c',f)
f=(up/'src/locale.c').read_text()
a=f.index('\nfind_locales(void)')
b=f.index('\n}',a)+2
part=f[a:b].replace('# ifndef MSWIN', '# ifdef X68K\n    locale_list=vim_strsave((char_u *)"C\\nPOSIX\\n");\n# elif !defined(MSWIN)',1)
f=f[:a]+part+f[b:]
put(src/'locale.c',f)
f=(up/'src/version.c').read_text().replace('#if !defined(USE_SYSTEM) && defined(UNIX)', '#if !defined(USE_SYSTEM) && defined(UNIX) && !defined(X68K)')
put(src/'version.c',f)

f=(up/'src/optiondefs.h').read_text()
a=f.index('    {"shell",')
b=f.index('    {"shellcmdflag",',a)
f=f[:a]+f[a:b].replace('(char_u *)"sh",','(char_u *)"command.x",')+f[b:]
a=f.index('    {"shellcmdflag",')
b=f.index('    {"shellpipe",',a)
f=f[:a]+f[a:b].replace('(char_u *)"-c",','(char_u *)"/c",')+f[b:]
a=f.index('    {"shellpipe",')
b=f.index('    {"shellquote",',a)
f=f[:a]+f[a:b].replace('(char_u *)"| tee",','(char_u *)">",')+f[b:]
a=f.index('    {"shortname",')
b=f.index('    {"showbreak",',a)
f=f[:a]+f[a:b].replace('(char_u *)FALSE, (char_u *)0L','(char_u *)TRUE, (char_u *)0L')+f[b:]
a=f.index('    {"termresize",')
b=f.index('    {"termsync",',a)
f=f[:a]+f[a:b].replace('#ifdef UNIX','#if defined(UNIX) && !defined(X68K)')+f[b:]
f=f.replace('# elif defined(UNIX)\n\t\t\t    // Add an extra file name', '# elif defined(X68K)\n                            (char_u *)\"internal\",\n# elif defined(UNIX)\n\t\t\t    // Add an extra file name')
put(src/'optiondefs.h',f)


f=(up/'src/screen.c').read_text().replace('clear_TabPageIdxs(void)\n{', 'clear_TabPageIdxs(void)\n{\n    if (TabPageIdxs==NULL) return; // screen allocation can fail on 12 MiB')
put(src/'screen.c',f)

f=(up/'src/misc1.c').read_text()
a=f.index('\nget_cmd_output(');b=f.index('\n}',a)+2
part=f[a:b].replace('command = make_filter_cmd(cmd, infile, tempname);', 'command = vim_strsave(cmd);')
part=part.replace('call_shell(command, SHELL_DOOUT | SHELL_EXPAND | flags);', 'x68_call_shell_with_io(command, infile, tempname, SHELL_DOOUT | SHELL_EXPAND | flags);')
f=f[:a]+part+f[b:]
put(src/'misc1.c',f)

f=(up/'src/option.c').read_text().replace('#ifdef UNIX\n\t    // \'modeline\' defaults to off for root', '#if defined(UNIX) && !defined(X68K)\n\t    // \'modeline\' defaults to off for root')
put(src/'option.c',f)
f=(up/'src/fuzzy.c').read_text()
needle='    // ensure n * MATCH_MAX_LEN * 2 won\'t overflow'
replacement='''    // setup_match_struct truncates the candidate. The full-string
    // precheck may have matched characters beyond that boundary. Reject
    // an impossible bounded subsequence before allocating the DP matrix.
    int matched=0;
    for (int h=0;h<m && matched<n;++h)
        if (match.lower_needle[matched]==match.lower_haystack[h]) ++matched;
    if (matched<n) return SCORE_MIN;

'''+needle
assert needle in f;f=f.replace(needle,replacement,1)
put(src/'fuzzy.c',f)

(src/'auto').mkdir(exist_ok=True)
put(src/'auto/config.h',(root/'config.h').read_text())
put(src/'os_x68k.h',(root/'os_x68k.h').read_text())
put(src/'auto/osdef.h','/* Newlib headers supply declarations. */\n')
put(src/'auto/pathdef.c','''#include "vim.h"
char_u *default_vim_dir = (char_u *)"";
char_u *default_vimruntime_dir = (char_u *)"";
char_u *all_cflags = (char_u *)"m68k-xelf-gcc -m68000 -O2 -g Newlib";
char_u *all_lflags = (char_u *)"elf2x68k Newlib -lm";
char_u *compiled_user = (char_u *)"X68000 port";
char_u *compiled_sys = (char_u *)"Human68k / elf2x68k";
''')
m=re.search(r'^BASIC_SRC = (.*?)(?=\n\n)',(up/'src/Makefile').read_text(),re.M|re.S).group(1)
names=re.findall(r'[\w/]+\.c',m)
names=[n for n in names if n not in ('os_unix.c','auto/pathdef.c')]
names += ['xdiff/xdiffi.c','xdiff/xemit.c','xdiff/xprepare.c','xdiff/xutils.c','xdiff/xhistogram.c','xdiff/xpatience.c']
put(build/'sources.mk','CORE_NAMES := '+' '.join(n[:-2] for n in names)+'\n')
commit=source_commit(up)
put(root/'UPSTREAM.json',json.dumps({'repository':'https://github.com/vim/vim','commit':commit,'version':'9.2.1428','retrieved':'2026-11-29','license':'Vim license: upstream LICENSE and runtime/doc/uganda.txt'},indent=2)+'\n')

(build/'sources.mk').touch()


f=(up/'src/search.c').read_text().replace('#define SEARCH_STAT_DEF_TIMEOUT 40L','#define SEARCH_STAT_DEF_TIMEOUT 2000L')
put(src/'search.c',f)

f=(up/'src/vim9script.c').read_text().replace('else if (mch_isFullName(tv.vval.v_string))','else if (mch_isFullName(tv.vval.v_string) || vim_ispathsep(*tv.vval.v_string))')
put(src/'vim9script.c',f)

# A zero-time poll can cross an IOCS timer tick before its first wait.
# Negative callback time means infinite wait, so clamp an expired finite
# deadline on the first iteration as well as subsequent iterations.
f=(up/'src/ui.c').read_text()
needle='\tdid_call_wait_func = TRUE;\n\tif (wait_func(wait_time, &interrupted, FALSE))'
replacement='\tif (wtime >= 0 && wait_time < 0)\n\t    wait_time = 0;\n'+needle
assert needle in f
f=f.replace(needle,replacement,1)
put(src/'ui.c',f)

patchdir=root/'patches'
patchdir.mkdir(exist_ok=True)
changed=['ui.c','vim9script.c','search.c','option.c','fuzzy.c','misc1.c','screen.c','session.c','vim9cmds.c','syntax.c','autocmd.c','ex_docmd.c','locale.c','strings.c','ex_cmds.c','regexp.c','regexp_bt.c','regexp_nfa.c','evalfunc.c','vim.h','term.c','cmdexpand.c','mbyte.c','fileio.c','bufwrite.c','buffer.c','filepath.c','findfile.c','memline.c','viminfo.c','version.c','optiondefs.h']
patch=''
for name in changed:
    patch+=''.join(difflib.unified_diff((up/'src'/name).read_text().splitlines(True),(src/name).read_text().splitlines(True),fromfile='a/src/'+name,tofile='b/src/'+name))
put(patchdir/'vim-x68k.patch',patch)
shutil.copyfile(up/'LICENSE',root/'VIM-LICENSE')
