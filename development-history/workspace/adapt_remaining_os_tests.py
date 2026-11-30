from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text()
s=s.replace("'test_cpoptions.vim']:","'test_cpoptions.vim','test_functions.vim','test_filter_cmd.vim','test_regexp_utf8.vim','test_rename.vim','test_popupwin.vim','test_fnamemodify.vim','test_plugin_glvs.vim']:",1)
needle="            text=text.replace(\"    let result = system('set | findstr"
a=s.index(needle);b=s.index('\n',a)
s=s[:b]+'''\n            text=text.replace("    let result = system('echo %FOO%')", "    let result = has('human68k') ? matchstr(system('set'), '\\\\%(^\\\\|\\\\n\\\\)FOO=\\\\zs[^\\\\n]*') : system('echo %FOO%')")'''+s[b:]
needle="        elif filename=='test_cpoptions.vim':"
insert="""        elif filename=='test_functions.vim':
            a=text.index('func Test_executable_single_character_dir()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace("if has('win32')", "if has('win32') || has('human68k')").replace('.bat', '.x')
            text=text[:a]+part+text[b:]
            a=text.index('func Test_exepath()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace("    call assert_notequal(exepath('sh'), '')", "    call assert_notequal(exepath(has('human68k') ? 'command' : 'sh'), '')")
            text=text[:a]+part+text[b:]
        elif filename=='test_filter_cmd.vim':
            text=text.replace("if has('win32')", "if has('win32') || has('human68k')")
            text=text.replace('  let helplang=&helplang', "  let x68_saved_hf=&helpfile\\n  defer execute('let &helpfile=' .. string(x68_saved_hf))\\n  set helpfile&\\n  let helplang=&helplang")
            text=text.replace('[" 1 /path/vim.c:  "]', '[" 1 " .. (has("human68k") ? fnamemodify("/path/vim.c", ":p") : "/path/vim.c") .. ":  "]')
        elif filename=='test_regexp_utf8.vim':
            text=text.replace("  if has('win32')\\n    let fnamechars_ok", "  if has('win32') || has('human68k')\\n    let fnamechars_ok")
        elif filename=='test_rename.vim':
            text=text.replace("if !has('win32') && !IsRoot()", "if !has('win32') && !has('human68k') && !IsRoot()")
        elif filename=='test_popupwin.vim':
            a=text.index('func Test_popupwin_buffer_with_swapfile()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace("  call writefile(['some text'", "  let &directory='.'\\n  call writefile(['some text'",1).replace('.XopenFile.swp','XopenFil.swp')
            text=text[:a]+part+text[b:]
        elif filename=='test_plugin_glvs.vim':
            text=text.replace('GetLatestVimScripts.dat','GetLatestVimScr.dat')
        elif filename=='test_fnamemodify.vim':
            # :S uses native DOS quoting even when the option names sh/tcsh.
            a=text.index("  call assert_equal('''abc def'''");b=text.index('  sp test_alot.vim',a)
            dos='''  if has('human68k')
    call assert_equal('"abc def"', fnamemodify('abc def', ':S'))
    call assert_equal('"abc"" ""def"', fnamemodify('abc" "def', ':S'))
    call assert_equal('"abc""%""def"', fnamemodify('abc"%"def', ':S'))
    call assert_equal('"abc'' ''def"', fnamemodify('abc'' ''def', ':S'))
    call assert_equal('"abc''%''def"', fnamemodify('abc''%''def', ':S'))
  else
'''
            text=text[:a]+dos+text[a:b]+'  endif\\n'+text[b:]
            text=text.replace("'test_alot,''test_alot'',test_alot.vim'", "(has('human68k') ? 'test_alot,\"test_alot\",test_alot.vim' : 'test_alot,''test_alot'',test_alot.vim')")
            text=text.replace('"\\\'abc\\\\ndef\\\'"', '(has("human68k") ? "\\\\\\\"abc\\\\ndef\\\\\\\"" : "\\\'abc\\\\ndef\\\'")')
            text=text.replace('"\\\'abc\\\\\\\\\\\\ndef\\\'"', '(has("human68k") ? "\\\\\\\"abc\\\\ndef\\\\\\\"" : "\\\'abc\\\\\\\\\\\\ndef\\\'")')
            text=text.replace("fnamemodify('.', ':p:h:h:h') .. '/'", "substitute(fnamemodify('.', ':p:h:h:h'), '/$', '', '') .. '/'")
"""
assert needle in s;s=s.replace(needle,insert+needle,1)
s=s.replace("        reasons={", "        reasons={\n            'test_functions.vim': {'Test_glob_symlinks': 'Human68k has no symbolic-link filesystem objects; both dangling and live links required by this test cannot be created'},",1)
p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
needle="    print('Upstream option-test generation:',info,flush=True)"
insert='''    if code==0 and (TD/'opt_test.vim').exists():
        generated=(TD/'opt_test.vim').read_text()
        (OUT/'logs/opt_test-original.vim').write_text(generated)
        a=generated.index('func Test_opt_set_columns()');b=generated.index('\\nendfunc',a)+len('\\nendfunc')
        original_case=generated[a:b]
        supported=original_case.replace('Test_opt_set_columns()', 'Test_x68_columns_within_ram()').replace('10000','512')
        generated=generated[:a]+original_case.replace('func Test_opt_set_columns()','func Test_opt_set_columns()\\n  throw "Skipped: UTF-8 10000-column screen and six composing planes alone exceed 12 MiB; supported numeric cases are exercised in Test_x68_columns_within_ram"',1)+generated[b:]+'\\n'+supported+'\\n'
        (TD/'opt_test.vim').write_text(generated)
        (OUT/'generated-options.patch').write_text(''.join(difflib.unified_diff((OUT/'logs/opt_test-original.vim').read_text().splitlines(True),generated.splitlines(True),fromfile='generated/opt_test.vim',tofile='human68k/opt_test.vim')))
'''
assert needle in s;s=s.replace(needle,insert+needle,1)
p.write_text(s)
