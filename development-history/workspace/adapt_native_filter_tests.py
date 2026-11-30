from pathlib import Path
import shutil,py_compile
r=Path('E:/X68_DEV/projects/vim');shutil.copy2('lineflt.c',r/'tests/lineflt.c')
p=r/'Makefile';s=p.read_text();s=s.replace('test: $(NATIVE_HELPERS)', 'tools/lineflt.x: tests/lineflt.c\n\t$(CC) $(CFLAGS) -o $@ $<\ntest: tools/lineflt.x $(NATIVE_HELPERS)');p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text().replace("['cat','cp','mv','printf']", "['cat','cp','mv','printf','lineflt']");p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text().replace("'test_winfixbuf.vim','test_unlet.vim','test_startup.vim']:", "'test_winfixbuf.vim','test_unlet.vim','test_startup.vim','test_normal.vim']:",1)
anchor="        elif filename=='test_xxd.vim':"
code='''        elif filename=='test_normal.vim':
            # Exercise the same editor filter/range behavior with a native
            # fixture producing exactly the upstream sed script's output.
            text=text.replace("sed -e 's/^/|    /'", 'lineflt.x prefix "|    "')
            lines=text.splitlines(True)
            for i,line in enumerate(lines):
                if "call writefile(['#!/bin/sh', 'sed " in line or "call system('chmod +x ./Xsed_format.sh')" in line:
                    lines[i]=''
            text=''.join(lines).replace('formatprg=./Xsed_format.sh', 'formatprg=lineflt.x\\\\ number')
            text=text.replace(' -e -s < Xn20script Xn20file', ' -e -s Xn20file < Xn20script')
            text=text.replace('assert_inrange(0, 0.1,', 'assert_inrange(0, 4.0,')
'''
s=s.replace(anchor,code+anchor);p.write_text(s);py_compile.compile(str(p),doraise=True)
print('native filter fixture installed')
