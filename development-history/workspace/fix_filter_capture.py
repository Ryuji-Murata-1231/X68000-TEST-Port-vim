from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text();anchor="put(src/'ex_cmds.c',f)";insert="""f=f.replace('cmd_buf = make_filter_cmd(cmd, itmp, otmp);', 'cmd_buf = vim_strsave(cmd);')
f=f.replace('if (call_shell(cmd_buf, SHELL_FILTER | SHELL_COOKED | shell_flags))', 'if (x68_call_shell_with_io(cmd_buf, itmp, otmp, SHELL_FILTER | SHELL_COOKED | shell_flags))')
""";s=s.replace(anchor,insert+anchor);p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text().replace("'test_plugin_netrw.vim']:","'test_plugin_netrw.vim','test_xxd.vim']:")
anchor="        elif filename=='test_system.vim':"
code='''        elif filename=='test_xxd.vim':
            # COMMAND.X requires redirection after the complete argument list.
            text=text.replace("' -i < XXDfile -n StdIn'", "' -i -n StdIn < XXDfile'")
            # Feed identical byte strings through an input file; COMMAND.X
            # does not provide Unix printf or concurrent shell pipelines.
            counter=[0]
            def printf_input(m):
                counter[0]+=1
                name='Xprintf'+str(counter[0])
                data=m.group(1).replace(r'\\n','\\n').replace(r'\\r','\\r')
                blob='0z'+data.encode('latin1').hex()
                return "  call writefile("+blob+", '"+name+"', 'D')\\n  exe 'r! "
            text=re.sub(r''' + "'''" + '''  exe 'r! printf "([^"\\n]*)" \\| ''' + "'''" + ''',printf_input,text)
            # Each converted command must read the corresponding source file.
            lines=text.splitlines(True);current=None
            for i,line in enumerate(lines):
                if "call writefile(0z" in line and "'Xprintf" in line:
                    current=re.search("'([^']+)'",line).group(1)
                elif current and "exe 'r! " in line:
                    # Append redirection to the finished Vim expression.
                    lines[i]=line.rstrip()+" . ' < "+current+"'\\n";current=None
            text=''.join(lines)
'''
s=s.replace(anchor,code+anchor);p.write_text(s)
import py_compile;py_compile.compile(str(p),doraise=True)
