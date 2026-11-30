from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text()
needle="f=f[:a]+part+f[b:]\nput(src/'fileio.c',f)"
assert needle in s
replacement="""f=f[:a]+part+f[b:]
f=f.replace('vim_rename(char_u *from, char_u *to)\\n{', '''vim_rename(char_u *from, char_u *to)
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
put(src/'fileio.c',f)"""
s=s.replace(needle,replacement,1)
needle="(src/'auto').mkdir(exist_ok=True)"
insert="""f=(up/'src/screen.c').read_text().replace('clear_TabPageIdxs(void)\\n{', 'clear_TabPageIdxs(void)\\n{\\n    if (TabPageIdxs==NULL) return; // screen allocation can fail on 12 MiB')
put(src/'screen.c',f)

"""
assert needle in s;s=s.replace(needle,insert+needle,1).replace("changed=['session.c'","changed=['screen.c','session.c'",1);p.write_text(s)
p=r/'os_x68k.c';s=p.read_text()
needle='int mch_FullName(char_u *name, char_u *buf, int len, int force UNUSED)'
insert='''/* No symbolic links exist on Human68k: absolute path components can
 * be reduced lexically, including a /.. that resolves to the volume root. */
static void x68_reduce_absolute(char_u *name)
{
    char_u *head=name+3,*read=head,*write=head;
    size_t positions[MAXPATHL/2]; int count=0;
    if (!ASCII_ISALPHA(name[0]) || name[1]!=':' || !vim_ispathsep(name[2])) return;
    int trailing=STRLEN(name)>3 && vim_ispathsep(name[STRLEN(name)-1]);
    while (*read) {
        while (vim_ispathsep(*read)) ++read;
        char_u *part=read;
        while (*read && !vim_ispathsep(*read)) MB_PTR_ADV(read);
        size_t length=read-part;
        if (!length || (length==1 && part[0]=='.')) continue;
        if (length==2 && part[0]=='.' && part[1]=='.') {
            if (count) write=name+positions[--count];
            continue;
        }
        positions[count++]=write-name;
        if (write>head) *write++=psepc;
        memmove(write,part,length); write+=length;
    }
    if (trailing && write>head) *write++=psepc;
    *write=0;
}
'''
assert needle in s;s=s.replace(needle,insert+needle,1)
s=s.replace('    slash_adjust(buf);\n    simplify_filename(buf);','    slash_adjust(buf);\n    x68_reduce_absolute(buf);\n    simplify_filename(buf);',1)
s=s.replace("return mch_has_exp_wildcard(p) || vim_strchr(p,'$')!=NULL;", "return mch_has_exp_wildcard(p) || vim_strpbrk(p,(char_u *)\"$`\")!=NULL;")
p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
needle='    shutil.copy2(ROOT / \'vim.x\', WORK / \'src/vim.x\')'
insert="    for source in (UPSTREAM/'src').glob('*.c'):\n        shutil.copy2(source,WORK/'src'/source.name)\n"
# Prepare helpers too: an already prepared runtime still needs source fixtures.
assert needle in s;s=s.replace(needle,insert+needle,1)
p.write_text(s)
