from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare_run68.py';s=p.read_text();old="s=s.replace('for (i = HUMAN68K_USER_FILENO_MIN; i < FILE_MAX; i++)', 'for (i = nest_cnt ? 0 : HUMAN68K_USER_FILENO_MIN; i < FILE_MAX; i++)',1)";assert old in s;s=s.replace(old,'# ALLCLOSE preserves the five standard descriptors; exit closes copies below.')
old='static void RestoreExecFiles(void) {\n  memcpy(finfo, exec_files[nest_cnt], sizeof exec_files[0]);'
new='static void RestoreExecFiles(void) {\n  for (int i=0; i<HUMAN68K_USER_FILENO_MIN; ++i)\n    if (finfo[i].is_opened) CloseFile(&finfo[i]);\n  memcpy(finfo, exec_files[nest_cnt], sizeof exec_files[0]);'
assert old in s;s=s.replace(old,new);s=s.replace("'DOS_DUP/DUP2/CLOSE support standard handles'", "'DOS_DUP/DUP2/CLOSE support standard handles; ALLCLOSE preserves standard descriptors, EXEC exit releases their private copies'");p.write_text(s)
p=r/'prepare.py';s=p.read_text();anchor="put(src/'optiondefs.h',f)";s=s.replace(anchor,"f=f.replace('# elif defined(UNIX)\\n\\t\\t\\t    // Add an extra file name', '# elif defined(X68K)\\n                            (char_u *)\\\"internal\\\",\\n# elif defined(UNIX)\\n\\t\\t\\t    // Add an extra file name')\n"+anchor);p.write_text(s)
p=r/'config.h';s=p.read_text().replace('#define DFLT_DIR "."','#define DFLT_DIR ".,./"');p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text();old="'test_plugin_netrw.vim','test_xxd.vim']:";s=s.replace(old,"'test_plugin_netrw.vim','test_xxd.vim','test_quickfix.vim','test_listdict.vim','test_vim9_assign.vim','test_vim9_builtin.vim','test_vim9_func.vim','test_vim9_interface.vim','test_winfixbuf.vim','test_unlet.vim']:",1)
s=s.replace("'test_registers.vim','test_trycatch.vim']:","'test_registers.vim','test_trycatch.vim','test_vim9_builtin.vim','test_vim9_func.vim','test_vim9_interface.vim','test_winfixbuf.vim']:",1)
s=s.replace("text=text.replace('Xwfcfile~','Xwfcfil~').replace('Xwf2file_conversion_err','Xwf2conv_err')", "text=text.replace('Xwfcfile~','Xwfcfil~').replace('Xwf2file_conversion_err~','Xwf2con~').replace('Xwf2file_conversion_err','Xwf2conv_err')")
s=s.replace("            if filename=='test_vim9_import.vim':", "            if filename=='test_winfixbuf.vim':\n                text=text.replace('test_winfixbuf_Test_mksession.vim','Xwfb_session.vim').replace('.unittest','.tst')\n            if filename=='test_vim9_builtin.vim':\n                text=text.replace(\"assert_equal(['123'], systemlist('echo 123'))\", \"assert_equal([\\\"123\\\\r\\\"], systemlist('echo 123'))\")\n                text=text.replace('Test_call_imports_importme', 'Ximportme')\n            if filename=='test_vim9_import.vim':")
anchor="        elif filename=='test_xxd.vim':"
extra='''        elif filename=='test_plugin_netrw.vim':
            a=text.index('func Test_netrw_home_setting()');b=text.index('\\nendfunc',a)
            text=text[:a]+text[a:b].replace("has('win32')", "has('win32') || has('human68k')")+text[b:]
        elif filename=='test_unlet.vim':
            text=text.replace("has('win32') ? 'set'", "(has('win32') || has('human68k')) ? 'set'")
        elif filename=='test_vim9_assign.vim':
            # Keep the actual 1000-level boundary, using 2000 type aliases
            # rather than materialising 100000 type declarations in 12 MiB.
            a=text.index('  # Nesting type aliases cannot');b=text.index('  v9.CheckSourceFailure',a)
            text=text[:a]+text[a:b].replace('100000','2000')+text[b:]
        elif filename=='test_listdict.vim':
            a=text.index('  # adding a new job');b=text.index('  # adding a new object',a)
            text=text[:a]+"  if has('job') && has('channel')\\n"+text[a:b]+"  endif\\n"+text[b:]
            text+="\\nfunc Test_x68_nested_job_channel_types()\\n  CheckFeature job\\n  CheckFeature channel\\nendfunc\\n"
        elif filename=='test_quickfix.vim':
            text=text.replace('func Xtest_Xhistory_check_order(cchar)\\n', 'func Xtest_Xhistory_check_order(cchar)\\n  call s:setup_commands(a:cchar)\\n')
            a=text.index('func Test_vimgrep_existing_swapfile()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace('  call writefile', "  let &directory='.'\\n  call writefile",1).replace('.Xapple.swp','Xapple.swp').replace('.Xapple.swo','Xapple.swo')
            text=text[:a]+part+text[b:]
'''
assert anchor in s;s=s.replace(anchor,extra+anchor);p.write_text(s)
import py_compile
for f in ['prepare.py','prepare_run68.py','tests/platform_adapt.py']:py_compile.compile(str(r/f),doraise=True)
print('ALLCLOSE fix and remaining fixture scope applied')
