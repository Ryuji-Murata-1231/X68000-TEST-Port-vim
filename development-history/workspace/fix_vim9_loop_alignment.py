from pathlib import Path
r=Path('/e/X68_DEV/projects/vim');p=r/'prepare.py';s=p.read_text()
marker="# File-name autocommands keep thousands"
insert="""# m68k aligns int to 2 bytes. jump_T.jump_where is at offset 4,
# whileloop_T.while_end is at offset 2: they cannot share a union write.
f=(up/'src/vim9cmds.c').read_text()
a=f.index('\\ncompile_fill_jump_to_end('); b=f.index('\\n}',a)+2
part=f[a:b].replace('isn->isn_arg.jump.jump_where = jump_where;', '''if (isn->isn_type == ISN_WHILE)
            isn->isn_arg.whileloop.while_end = jump_where;
        else if (isn->isn_type == ISN_FOR)
            isn->isn_arg.forloop.for_end = jump_where;
        else
            isn->isn_arg.jump.jump_where = jump_where;''')
f=f[:a]+part+f[b:]
put(src/'vim9cmds.c',f)
"""
assert marker in s;s=s.replace(marker,insert+marker,1)
s=s.replace("changed=['syntax.c'", "changed=['vim9cmds.c','syntax.c'")
p.write_text(s)
