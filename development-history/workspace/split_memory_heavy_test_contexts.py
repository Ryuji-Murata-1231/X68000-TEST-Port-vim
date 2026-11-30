from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text()
anchor="        elif filename=='test_listdict.vim':\n"
insert='''            # Keep every 999/1000/1001/1002-depth assertion, but avoid
            # retaining all three helpers' script contexts in one 12 MiB Vim.
            a=text.index('func Test_deep_nested_listdict_compare()');b=text.index('\\nendfunc',a)+len('\\nendfunc')
            deep=text[a:b]
            variants=[]
            for suffix,helper in [('', 'CheckTransLegacySuccess'),('_def','CheckTransDefSuccess'),('_script','CheckTransVim9Success')]:
                case=deep.replace('Test_deep_nested_listdict_compare()', 'Test_deep_nested_listdict_compare'+suffix+'()')
                variants.append(case.replace('CheckLegacyAndVim9Success',helper))
            text=text[:a]+'\\n\\n'.join(variants)+text[b:]
'''
assert anchor in s;s=s.replace(anchor,anchor+insert,1)
anchor="        elif filename=='test_quickfix.vim':\n"
insert='''            # The child is driven directly by the host harness using the
            # same Human68k binary/arguments, so a resident parent Vim does
            # not consume half the physical address space.
            text=text.replace("if RunVim([], [], '--clean -n -S Xscript Xscript')", "if X68StandaloneVimgrep()")
            a=text.index('func Test_vimgrep_without_swap_file()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace("readfile('Xresult')", "readfile('vimgrep.out')")
            text=text[:a]+part+text[b:]
            text += "\\nfunc X68StandaloneVimgrep()\\n  call assert_equal(['0'], readfile('vimgrep.rc'))\\n  return 1\\nendfunc\\n"
'''
assert anchor in s;s=s.replace(anchor,anchor+insert,1);p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text();anchor='def worker(number, names, timeout, copy=False):'
fn='''def standalone_vimgrep(td, timeout):
    """Run upstream's standalone -n regression without a resident parent."""
    script="vimgrep grep test_c*\\ncall writefile(['done'], 'Xresult')\\nqall!\\n"
    (td/'Xscript').write_text(script,encoding='ascii')
    (td/'Xresult').unlink(missing_ok=True)
    args=[str(RUN68_TARGET),str(VIM_TARGET),'-u','NONE','--not-a-term','--gui-dialog-file','guidialogfile','--clean','-n','-S','Xscript','Xscript']
    stem='standalone-vimgrep-'+td.parent.name
    start=time.monotonic()
    with (OUT/'logs'/(stem+'.console')).open('wb') as log:
        proc=subprocess.Popen(args,cwd=td,stdin=subprocess.DEVNULL,stdout=log,stderr=subprocess.STDOUT)
        try:code=proc.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            proc.kill();proc.wait();code='timeout'
    result=(td/'Xresult').read_bytes() if (td/'Xresult').exists() else b''
    (td/'vimgrep.out').write_bytes(result)
    (td/'vimgrep.rc').write_text(str(code)+'\\n',encoding='ascii')
    evidence=dict(command=args,exit_code=code,elapsed=time.monotonic()-start,result_hex=result.hex(),vim_x_sha256=hashlib.sha256(VIM_TARGET.read_bytes()).hexdigest())
    (OUT/'logs'/(stem+'.json')).write_text(json.dumps(evidence,indent=2))
    print(stem+': exit='+str(code)+' result='+repr(result),flush=True)

'''
assert anchor in s;s=s.replace(anchor,fn+anchor,1)
anchor="        if re.fullmatch(r'test\\d+', name):"
assert anchor in s;s=s.replace(anchor,"        if name=='test_quickfix':\n            standalone_vimgrep(td,timeout)\n"+anchor,1)
p.write_text(s);compile(s,str(p),'exec')
