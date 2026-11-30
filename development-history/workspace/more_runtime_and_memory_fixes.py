from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/upstream_tests.py';s=p.read_text()
needle="    (td / 'runtest.vim').write_text(modified)"
fragment=Path('isolate_memory_tests.txt').read_text()
insert="    modified = modified.replace('\\\" Execute the tests in alphabetical order.', "+repr(fragment+'" Execute the tests in alphabetical order.')+")\n"
assert needle in s;s=s.replace(needle,insert+needle,1);p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text().replace("'test_hardcopy.vim']:","'test_hardcopy.vim','test_search_stat.vim','test_lambda.vim','test_plugin_tohtml.vim']:",1)
needle="        elif filename=='test_hardcopy.vim':"
insert='''        elif filename=='test_search_stat.vim':
            # Preserve the actual 1ms timeout assertion on the slower CPU;
            # 500000 lines plus the temporary list exceed 12 MiB.
            text=text.replace("repeat(['foobar', 'foo', 'fooooobar', 'foba', 'foobar'], 100000)", "repeat(['foobar', 'foo', 'fooooobar', 'foba', 'foobar'], 2000)")
        elif filename=='test_lambda.vim':
            a=text.index('func Test_lambda_circular_reference()');b=text.index('\\nendfunc',a)+len('\\nendfunc')
            original_case=text[a:b]
            supported=original_case.replace('Test_lambda_circular_reference()', 'Test_lambda_circular_reference_within_ram()').replace('10000','1000')
            limited=original_case.replace('func Test_lambda_circular_reference()', "func Test_lambda_circular_reference()\\n  throw 'Skipped: 10000 cyclic closures and their captured function contexts exceed the 12 MiB machine; the same GC sequence is separately exercised with 1000 closures'",1)
            text=text[:a]+limited+text[b:]+'\\n'+supported+'\\n'
        elif filename=='test_plugin_tohtml.vim':
            text=text.replace('Test_tohtml_basic_no_css.c','Thtml_nc.c').replace('Test_tohtml_basic.c','Thtml.c').replace('.html','.htm')
            for old,new in [('Test_tohtml_basic.c.html','Thtml.c.htm'),('Test_tohtml_basic_no_css.c.html','Thtml_nc.c.htm')]:
                (td/'samples'/new).write_bytes((upstream/'src/testdir/samples'/old).read_bytes())
'''
assert needle in s;s=s.replace(needle,insert+needle,1);p.write_text(s)
p=r/'prepare_runtime.py';s=p.read_text()
s=s.replace("(r/'build/runtime.stamp').touch()",'''# HTML extensions exceed Human68k's three-byte extension limit.
name='syntax/2html.vim'
original=(up/name).read_text()
ported=original.replace("(settings.use_xhtml ? 'xhtml' : 'html')", "(has('human68k') ? 'htm' : (settings.use_xhtml ? 'xhtml' : 'html'))")
(r/'runtime/syntax').mkdir(parents=True,exist_ok=True)
(r/'runtime'/name).write_text(ported)
with (r/'patches/runtime-x68k.patch').open('a') as f:
 f.write(''.join(difflib.unified_diff(original.splitlines(True),ported.splitlines(True),fromfile='upstream/runtime/'+name,tofile='human68k/runtime/'+name)))
(r/'build/runtime.stamp').touch()''')
p.write_text(s)
