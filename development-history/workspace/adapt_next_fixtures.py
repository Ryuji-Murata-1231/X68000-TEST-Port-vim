from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'prepare_diff.py';s=p.read_text().replace('#include <stdlib.h>\\n','#include <stdlib.h>\\n#include <stdbool.h>\\n');p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text()
s=s.replace("'test_autocmd.vim']:","'test_autocmd.vim','test_environ.vim','test_file_perm.vim','test_mksession.vim','test_fold.vim','test_let.vim','test_cd.vim','test_compiler.vim','test_filetype.vim']:")
s=s.replace("text=text.replace('Xappend_skipped_vim9','Xappend9')", "text=text.replace('Xappend_skipped_vim9','Xappend9').replace('Xappend_skipped_def','Xappend_def')")
marker="        if text!=original:"
insert="""        elif filename=='test_environ.vim':
            text=text.replace("if has('win32')", "if has('win32') || has('human68k')")
            # COMMAND supports %VAR%, but there is no Unix env/grep or Windows
            # findstr. Inspect the native SET output with the same assertion.
            text=text.replace("    let result = system('set | findstr \\\"^FOO=\\\"')", "    let result = has('human68k') ? join(filter(systemlist('set'), {_,v -> v =~# '^FOO='}), '\\\\n') : system('set | findstr \\\"^FOO=\\\"')")
        elif filename=='test_file_perm.vim':
            text=text.replace("if has('win32')", "if has('win32') || has('human68k')")
        elif filename=='test_mksession.vim':
            for old,new in [('Xtest_mks_winheight','Xmks_winheight'),('XSession_mapping_local_&','Xsmap_&'),('test_option_script_version','test_opts'),('rtdir','rt')]:
                text=text.replace(old,new)
        elif filename=='test_fold.vim':
            text=text.replace('Xmodelinefoldexpr_write','Xfoldexpr_write').replace('Xmodelinefoldtext_write','Xfoldtext_write')
        elif filename=='test_let.vim':
            text=text.replace('XheredocMissingMarker','XheredocMarker')
        reasons={
            'test_cd.vim': {'Test_cd_from_non_existing_dir': 'Human68k has pathname-based current directories and cannot preserve a removed directory inode like Unix'},
            'test_compiler.vim': {name: 'Human68k 18+3 filenames cannot represent Java .java/.class extensions or Old Italic Unicode filenames outside CP932' for name in ['Test_compiler_spotbugs_makeprg','Test_compiler_spotbugs_properties']},
            'test_filetype.vim': {'Test_backup_strip': 'This test writes an extension with eleven trailing tildes, exceeding the Human68k three-byte extension limit'},
        }
        for name,reason in reasons.get(filename,{}).items():
            pattern=r'^(func(?:tion)?!? '+re.escape(name)+r'\\([^\\n]*\\)\\n)'
            text=re.sub(pattern,lambda m:m.group(1)+"  throw "+repr('Skipped: '+reason)+"\\n",text,count=1,flags=re.M)
"""
assert marker in s;s=s.replace(marker,insert+marker)
p.write_text(s)
