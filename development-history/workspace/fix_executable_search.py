from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'diff_x68k.c';s=p.read_text();s=s.replace('void xdl_bug(const char *message) { fprintf(stderr,"diff: %s\\n",message); exit(2); }\n','');p.write_text(s)
p=r/'os_x68k.c';s=p.read_text();old='''int mch_can_exe(char_u *n, char_u **path, int use_path UNUSED)
{ if (path) *path=NULL; return access((char *)n,X_OK)==0; }'''
new='''static int executable_at(const char *directory, size_t length,
        const char *name, char_u **result)
{
    char candidate[MAXPATHL];
    const char *extensions[]={"", ".x", ".z"};
    for (int i=0;i<3;++i) {
        if (vim_snprintf(candidate,sizeof candidate,"%.*s%s%s%s",(int)length,
                    directory,length ? "/" : "",name,extensions[i]) >= (int)sizeof candidate)
            continue;
        struct stat st;
        if (stat(candidate,&st)==0 && S_ISREG(st.st_mode) && (st.st_mode&0111)) {
            if (result) *result=FullName_save((char_u *)candidate,FALSE);
            return TRUE;
        }
    }
    return FALSE;
}
int mch_can_exe(char_u *n, char_u **path, int use_path)
{
    if (path) *path=NULL;
    if (executable_at("",0,(char *)n,path)) return TRUE;
    if (!use_path || vim_strpbrk(n,(char_u *)"/\\\\:")!=NULL) return FALSE;
    const char *entry=getenv("PATH");
    if (!entry) return FALSE;
    do {
        const char *end=strchr(entry,';');
        size_t length=end ? (size_t)(end-entry) : strlen(entry);
        if (executable_at(entry,length,(char *)n,path)) return TRUE;
        if (!end) break;
        entry=end+1;
    } while (*entry);
    return FALSE;
}'''
assert old in s;s=s.replace(old,new);p.write_text(s)
