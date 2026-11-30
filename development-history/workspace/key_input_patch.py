from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
f=p/'os_x68k.c'
s=f.read_text()
needle='static int saved_stdin = -1;\n'
insert='''/* Human68k's default Left is ^H, indistinguishable from Backspace.
 * Keep the DOS/FEP input path, but give the four arrows distinct terminal
 * sequences while Vim owns the console. Never change F1/ASK bindings. */
static char saved_arrow_keys[4][6];
static int arrow_keys_active;
static void setup_arrow_keys(void)
{
    static const char keys[4][6] = {
        "\\033[A", "\\033[D", "\\033[C", "\\033[B"
    }; /* DOS FNCKEY 25=Up, 26=Left, 27=Right, 28=Down. */
    int i;
    if (arrow_keys_active) return;
    for (i=0; i<4; ++i) {
        _dos_fnckeygt(25+i, saved_arrow_keys[i]);
        _dos_fnckeyst(25+i, keys[i]);
    }
    arrow_keys_active=TRUE;
}
static void restore_arrow_keys(void)
{
    int i;
    if (!arrow_keys_active) return;
    for (i=0; i<4; ++i) _dos_fnckeyst(25+i, saved_arrow_keys[i]);
    arrow_keys_active=FALSE;
}
'''
assert s.count(needle)==1
s=s.replace(needle,needle+insert)
s=s.replace('static void restore_console(void)\n{','static void restore_console(void)\n{\n    restore_arrow_keys();')
needle='        atexit(restore_console);'
assert s.count(needle)==1
s=s.replace(needle,'        setup_arrow_keys();\n'+needle)
needle='        saved_break=_dos_breakck(-1); _dos_breakck(0);'
assert s.count(needle)==1
s=s.replace(needle,needle+'\n        setup_arrow_keys();')
# A failed child redirection must also return the editor's input state.
needle='''        vim_free(environment); emsg("Cannot redirect Human68k standard handles"); return -1;'''
replacement='''        if (isatty(0)) {
            saved_stdin=_dos_ioctrlgt(0);
            _dos_ioctrlst(0,saved_stdin|0x20);
            saved_break=_dos_breakck(-1); _dos_breakck(0);
            setup_arrow_keys();
        }
        if (was_raw) settmode(TMODE_RAW);
        vim_free(environment); emsg("Cannot redirect Human68k standard handles"); return -1;'''
assert s.count(needle)==1
s=s.replace(needle,replacement)
f.write_text(s)
(p/'tests/key-input/keyguard.c').write_text('''/* Verify that a child Vim restores all four caller-defined arrow strings. */
#include <stdio.h>
#include <string.h>
#include <x68k/dos.h>
int main(int argc, char **argv) {
    char original[4][6], after[4][6], name[1024], tail[256];
    const char custom[4][6]={"UP!","LEFT!","RGT!","DOWN!"};
    int i,rc,ok=1;
    if (argc!=2) return 2;
    for (i=0;i<4;i++) { _dos_fnckeygt(25+i,original[i]); _dos_fnckeyst(25+i,custom[i]); }
    snprintf(name,sizeof name,"%s -N -u NONE -i NONE -n -S CHECK.EX",argv[1]);
    rc=_dos_exec2(2,name,tail,NULL);
    if (rc>=0) rc=_dos_exec2(0,name,tail,NULL);
    for (i=0;i<4;i++) {
        _dos_fnckeygt(25+i,after[i]);
        if (memcmp(after[i],custom[i],6)!=0) ok=0;
        _dos_fnckeyst(25+i,original[i]);
    }
    FILE *f=fopen("RESTORE.TXT","wb");
    if (!f) return 3;
    fprintf(f,"exit=%d restored=%d\\n",rc,ok); fclose(f);
    return rc!=0 || !ok;
}
''')
# Record native defaults before running the editor; copy results into evidence.
(p/'tests/key-input/keydump.c').write_text('''#include <stdio.h>
#include <x68k/dos.h>
int main(int argc,char **argv) {
    char key[6]; int i,j; FILE *f;
    if(argc!=2 || !(f=fopen(argv[1],"wb"))) return 1;
    for(i=0;i<4;i++) { _dos_fnckeygt(25+i,key); fprintf(f,"%d",25+i);
        for(j=0;j<6;j++) fprintf(f," %02x",(unsigned char)key[j]); fputc('\\n',f); }
    fclose(f); return 0;
}
''')
check=p/'tests/check.py'
t=check.read_text()
needle='from cursor_check import check_cursor\n'
assert t.count(needle)==1
t=t.replace(needle,"from keyboard_check import check_keyboard\ncheck_keyboard()\nresults.append('keyboard')\n\n"+needle)
check.write_text(t)
