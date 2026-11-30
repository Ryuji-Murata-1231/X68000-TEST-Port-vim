from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
module=r/'tests/platform_adapt.py'
module.write_text('''"""Explicit, reviewable Human68k fixture and OS-condition adaptations."""
import difflib,re
def adapt(td,out,upstream):
    changes=[]
    for filename in ['test_writefile.vim','test_buffer.vim','test_backup.vim','test_conceal.vim']:
        original=(upstream/'src/testdir'/filename).read_bytes().decode('latin1')
        text=original
        if filename=='test_writefile.vim':
            a=text.index('func Test_write_binary_file()');b=text.index('endfunc',a)
            text=text[:a]+text[a:b].replace("if has('win32')", "if has('win32') || has('human68k')")+text[b:]
        elif filename=='test_buffer.vim':
            a=text.index('func Test_buffer_sbuf_cleanup()');b=text.index('endfunc',a)
            part=text[a:b].replace('  let bnr = bufnr()', '  let bnr = bufnr()\\n  let swap_fixture = swapname()')
            part=part.replace("call writefile([], '.XsplitCleanup.swp', 'D')", "call writefile([], swap_fixture, 'D')")
            text=text[:a]+part+text[b:]
        elif filename=='test_backup.vim':
            text=text.replace('Xbackup.txt~','Xbackup.tx~')
            reason='Skipped: Human68k filename limit (18+3) cannot represent the complete absolute path encoded into one backup filename; compact backup names are tested separately'
            for name in ['Test_backup2','Test_backup2_backupcopy']:
                text=text.replace('func '+name+'()\\n', 'func '+name+'()\\n  throw '+repr(reason)+'\\n',1)
        elif filename=='test_conceal.vim':
            text=text.replace('XTest_conceal_curpos','Xconceal_curpos')
        if text!=original:
            (td/filename).write_bytes(text.encode('latin1'))
            changes.extend(difflib.unified_diff(original.splitlines(True),text.splitlines(True),fromfile='upstream/'+filename,tofile='human68k/'+filename))
    (out/'platform-tests.patch').write_text(''.join(changes),encoding='utf-8')
''')
p=r/'tests/upstream_tests.py';s=p.read_text();a=s.index('    # The empty input file retains')
b=s.index('    patch_runner(td)',a)
s=s[:a]+"    from platform_adapt import adapt\n    adapt(td,OUT,UPSTREAM)\n"+s[b:]
s=s.replace("'unix':has('unix'),'reltime'", "'unix':has('unix'),'iconv':has('iconv'),'reltime'")
p.write_text(s)
# Provide the ANSI palette supported by Human68k's text console.
p=r/'prepare.py';s=p.read_text();needle='    {(int)KS_MS, "y"}, {(int)KS_LE, "\\\\b"},'
assert needle in s
s=s.replace(needle,needle+'\n    {(int)KS_CCO, "8"}, {(int)KS_CAF, "\\\\033[3%dm"},\n    {(int)KS_CAB, "\\\\033[4%dm"}, {(int)KS_OP, "\\\\033[0m"},')
p.write_text(s)
