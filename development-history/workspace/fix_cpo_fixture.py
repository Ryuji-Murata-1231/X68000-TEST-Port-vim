from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text().replace("'test_listener.vim']:","'test_listener.vim','test_cpoptions.vim']:",1)
needle="        elif filename=='test_filetype.vim':"
insert='''        elif filename=='test_cpoptions.vim':
            a=text.index('func Test_cpo_ampersand()');b=text.index('\\nendfunc',a)
            part=text[a:b].replace('    preserve\\n', "    preserve\\n    call writefile([swapname(bufnr())], 'XcpoSwapName')\\n")
            part=part.replace("filereadable('.XfileCpoAmp.swp')", "filereadable(readfile('XcpoSwapName')[0])")
            part=part.replace("call delete('.XfileCpoAmp.swp')", "call delete(readfile('XcpoSwapName')[0])\\n    call delete('XcpoSwapName')")
            text=text[:a]+part+text[b:]
'''
assert needle in s;s=s.replace(needle,insert+needle,1);p.write_text(s)
