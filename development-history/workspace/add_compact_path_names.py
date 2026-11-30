from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'os_x68k.c';s=p.read_text();s+='''
/* Human68k cannot encode an absolute path into a single 18+3 filename.
 * Use a stable 64-bit prefix of SHA-256 over its folded, normalized name.
 * The "h" plus 16 hexadecimal digits leaves room for a backup suffix. */
char_u *x68_path_hash_name(const char_u *name)
{
    if (name==NULL) return NULL;
    char_u *folded=str_foldcase((char_u *)name,(int)STRLEN(name),NULL,0);
    if (folded==NULL) return NULL;
    for (char_u *p=folded; *p; MB_PTR_ADV(p)) if (*p=='\\\\') *p='/';
    char_u *digest=sha256_bytes(folded,(int)STRLEN(folded),NULL,0);
    char_u *result=alloc(18);
    if (result) { result[0]='h';mch_memmove(result+1,digest,16);result[17]=NUL; }
    vim_free(folded);
    return result;
}
''';p.write_text(s)
p=r/'os_x68k.h';s=p.read_text();s+='\nunsigned char *x68_path_hash_name(const unsigned char *name);\n';p.write_text(s)
p=r/'prepare.py';s=p.read_text()
marker="put(src/'fileio.c',f)"
insert="""a=f.index('\\nbuf_modname('); b=f.index('\\n}',a)+2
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
f=f[:a]+part+f[b:]
"""
assert marker in s;s=s.replace(marker,insert+marker,1)
marker="put(src/'memline.c',f)"
insert="""a=f.index('\\nmake_percent_swname('); b=f.index('\\n}',a)+2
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
"""
assert marker in s;s=s.replace(marker,insert+marker,1)
marker="# Human68k reuses Unix common code"
insert="""f=(up/'src/session.c').read_text()
a=f.index('\\nget_view_file(int c)'); b=f.index('\\n}',a)+2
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
part=part.replace('    int\\t\\tlen = 0;\\n','').replace('    char_u\\t*p, *s;\\n','').replace('    char_u\\t*sname;\\n','')
f=f[:a]+part+f[b:]
put(src/'session.c',f)
"""
assert marker in s;s=s.replace(marker,insert+marker,1)
s=s.replace("changed=['vim9cmds.c'", "changed=['session.c','vim9cmds.c'")
p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text()
a=s.index("            reason='Skipped: Human68k filename limit")
b=s.index("        elif filename=='test_conceal.vim':",a)
s=s[:a]+r'''            for name in ['Test_backup2','Test_backup2_backupcopy']:
                a=text.index('func '+name+'()');b=text.index('\nendfunc',a)
                part=text[a:b]
                part=part.replace('  new\n', "  let x68_key=tolower(substitute(fnamemodify('Xbackup.txt', ':p'), '\\\\', '/', 'g'))\n  let x68_backup='h' .. sha256(x68_key)[0:15] .. '~'\n  new\n",1)
                part=part.replace('  sp *Xbackup.tx~', "  execute 'sp ' .. fnameescape(x68_backup)")
                part=part.replace("  call assert_match('%testdir%Xbackup.txt\\~', f)", "  call assert_equal(x68_backup, fnamemodify(f, ':t'))")
                text=text[:a]+part+text[b:]
'''+s[b:]
a=s.index("        elif filename=='test_mksession.vim':")
b=s.index("        elif filename=='test_fold.vim':",a)
part=s[a:b]
part+=r'''            a=text.index("  call assert_equal('Xviewdir/' .")
            b=text.index('  call assert_equal(1, &number)',a)
            text=text[:a]+"  let x68_key=tolower(substitute(expand('%:p'), '\\\\', '/', 'g'))\n  let x68_view='Xviewdir/h' .. sha256(x68_key)[0:15] .. '1.vim'\n  call assert_equal(x68_view, glob('Xviewdir/*'))\n"+text[b:]
'''
s=s[:a]+part+s[b:];p.write_text(s)
