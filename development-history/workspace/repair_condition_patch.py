from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text();s=s.replace('for m in re.finditer(r"["\'](X[A-Za-z0-9_&-]+)(?=\\.[A-Za-z]|["\'/])",text):', '''for m in re.finditer(r''' + "'''" + '''["'](X[A-Za-z0-9_&-]+)(?=\.[A-Za-z]|["'/])''' + "'''" + ''',text):''')
# DOS quoting has no percent expansion, so both truth values quote identically.
a="        elif filename=='test_search.vim':"
code='''        elif filename=='test_true_false.vim':
            lines=text.splitlines(True)
            for i,line in enumerate(lines):
                if 'call Try_arg_non_zero("shellescape(' in line:
                    lines[i]="  if has('human68k')\\n    call Try_arg_non_zero(\\\"shellescape('foo%', %v%)\\\", '\\\"foo%\\\"', '\\\"foo%\\\"')\\n  else\\n"+line+"  endif\\n"
            text=''.join(lines)
'''
s=s.replace(a,code+a);p.write_text(s)
p=r/'prepare.py';s=p.read_text();a=s.index("\nf=(up/'src/search.c')");tail=s[a:];s=s[:a];s=s.replace("patchdir=root/'patches'",tail+"\npatchdir=root/'patches'");s=s.replace("changed=['option.c'","changed=['search.c','option.c'");p.write_text(s)
import py_compile
py_compile.compile(str(r/'tests/platform_adapt.py'),doraise=True)
print('syntax checked')
