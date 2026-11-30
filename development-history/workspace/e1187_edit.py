from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim')
d=p/'tests/startup-defaults'
d.mkdir(exist_ok=True)
shutil.copy2(p/'vim.x',d/'before.x')
f=p/'os_x68k.c'
s=f.read_text(encoding='utf-8')
needle='void mch_early_init(void) { }'
assert s.count(needle)==1
code=r'''/* Resolve the portable runtime before options expand $VIMRUNTIME.
 * Human68k's PSP records the real executable directory even for PATH
 * launches from another working directory. Explicit user paths win. */
void mch_early_init(void)
{
    extern struct dos_psp *_PSP;
    const char *vim=getenv("VIM"), *runtime=getenv("VIMRUNTIME");
    static const char *subdirs[]={"VIM", "runtime", ""};
    char candidate[MAXPATHL], defaults[MAXPATHL];
    size_t len;

    if ((vim && *vim) || (runtime && *runtime) || _PSP==NULL) return;
    len=strnlen(_PSP->exe_path,sizeof _PSP->exe_path);
    if (len==0 || len==sizeof _PSP->exe_path) return;
    for (size_t i=0;i<sizeof subdirs/sizeof subdirs[0];++i) {
        if (len+strlen(subdirs[i])+16>=sizeof candidate) continue;
        memcpy(candidate,_PSP->exe_path,len);
        candidate[len]=0;
        if (candidate[len-1]!='/' && candidate[len-1]!='\\')
            strcat(candidate,"/");
        strcat(candidate,subdirs[i]);
        strcpy(defaults,candidate);
        if (*subdirs[i]) strcat(defaults,"/");
        strcat(defaults,"defaults.vim");
        if (access(defaults,R_OK)==0) {
            setenv("VIM",candidate,1);
            setenv("VIMRUNTIME",candidate,1);
            return;
        }
    }
}'''
# Raw Python text should contain C backslash character, not a two-character
# literal. The replacement below keeps C's '\\' spelling.
code=code.replace("!='\\\\\\\\'", "!='\\\\'")
f.write_text(s.replace(needle,code),encoding='utf-8')
f=p/'Makefile'
s=f.read_text(encoding='utf-8')
assert 'deploy: vim.x tools/diff.x $(NATIVE_HELPERS)' in s
s=s.replace('deploy: vim.x tools/diff.x $(NATIVE_HELPERS)','deploy: vim.x tools/diff.x $(NATIVE_HELPERS) deploy-runtime')
f.write_text(s,encoding='utf-8')
print('Updated early runtime discovery and deploy dependency')
