from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text();old="'test_startup.vim','test_normal.vim']:";s=s.replace(old,"'test_startup.vim','test_normal.vim','test_statusline.vim','test_window_cmd.vim','test_textprop.vim','util/vim9.vim']:",1)
s=s.replace("'test_vim9_interface.vim','test_winfixbuf.vim']:","'test_vim9_interface.vim','test_winfixbuf.vim','test_statusline.vim']:",1)
s=s.replace("'lineflt.x prefix \"|    \"'", "r'lineflt.x prefix \\\"|    \\\"'")
anchor="        elif filename=='test_normal.vim':"
code='''        elif filename=='util/vim9.vim':
            text=text.replace('XdefExecFailure', 'XdefExecFail')
        elif filename=='test_window_cmd.vim':
            a=text.index('func Test_abort_in_wincmd_f()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace('  let fname', "  let &directory='.'\\n  let fname",1).replace("$'.{fname}.swp'", "'test_f.sw.p'" if False else "'test_f.swp'")
            text=text[:a]+part+text[b:]
        elif filename=='test_textprop.vim':
            a=text.index('func Test_prop_add_over_uint16_max()');b=text.index('\\nendfunc',a)+len('\\nendfunc')
            original_case=text[a:b]
            supported=original_case.replace('Test_prop_add_over_uint16_max()', 'Test_prop_add_many_within_ram()').replace('0xffff','1023')
            supported=supported.replace('  call assert_fails("call prop_add(1, 1, {\'type\': \'overflow\', \'length\': 0})", \'E1580:\')\\n','')
            text=text[:a]+original_case.replace('func Test_prop_add_over_uint16_max()\\n', "func Test_prop_add_over_uint16_max()\\n  throw 'Skipped: prop_list creates 65535 dictionaries with seven fields plus list entries; their minimum storage plus Vim exceeds 12 MiB'\\n",1)+text[b:]+'\\n'+supported+'\\n'
'''
# Use repr to avoid nesting quotes in the literal assertion to remove.
line='  call assert_fails("call prop_add(1, 1, {\'type\': \'overflow\', \'length\': 0})", \'E1580:\')\n'
code=code.replace(next(x for x in code.splitlines() if 'supported=supported.replace' in x), '            supported=supported.replace('+repr(line)+",'')")
s=s.replace(anchor,code+anchor);p.write_text(s)
p=r/'config.h';s=p.read_text().replace('#define USR_EXRC_FILE "_exrc"','#define USR_EXRC_FILE "$HOME/_exrc"\n#define EXRC_FILE "_exrc"');p.write_text(s)
import py_compile;py_compile.compile(str(r/'tests/platform_adapt.py'),doraise=True)
print('common fixture stems and local exrc corrected')
