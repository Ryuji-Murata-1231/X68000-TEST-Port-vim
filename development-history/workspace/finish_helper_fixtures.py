from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text().replace(".rstrip().rstrip(')')", ".rstrip()[:-1]");p.write_text(s)
p=r/'tools/nativefs.c';s=p.read_text().replace('if (p) sprintf(p,"%s/%s",a,b); return p;', 'if (p) sprintf(p,"%s/%s",a,b);\n    return p;').replace('if (dir && !path) return 1;rc|=transfer', 'if (dir && !path) return 1;\n        rc|=transfer')
s=s.replace('    if (!strncmp(mode,"cat",3)) {','''    if (!strncmp(mode,"cat",3)) {
        struct fdent {char *name;unsigned int flags;};
        extern struct fdent __fd_list[];
        __fd_list[0].flags|=O_BINARY;__fd_list[1].flags|=O_BINARY;''');p.write_text(s)
# Human68k cannot represent CR / colon in any filename. This security case
# requires such an actual directory, unlike the other injection regressions.
p=r/'tests/platform_adapt.py';s=p.read_text().replace("'test_trycatch.vim']:","'test_trycatch.vim','test_plugin_netrw.vim']:")
s=s.replace("'test_functions.vim': {'Test_glob_symlinks'", "'test_plugin_netrw.vim': {'Test_netrw_NetrwMaps_CR_dirname': 'Human68k forbids CR and colon inside a filename; the attack directory required by this test cannot be created'},\n            'test_functions.vim': {'Test_glob_symlinks'")
p.write_text(s)
print('helper fixes updated')
