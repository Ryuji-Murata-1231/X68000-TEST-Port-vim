from pathlib import Path
import hashlib
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/upstream_tests.py';s=p.read_text()
anchor="        (OUT / 'manifest.json').write_text("
a=s.index(anchor)
s=s[:a]+'''        # Start the long independent files together; this changes only
        # scheduling, not the target set or per-file execution semantics.
        long_files=['test_quickfix','test_autocmd','test_listdict','test_filetype','test_ins_complete','test_spell','test_vim9_builtin','test_vimscript']
        names=[n for n in long_files if n in names]+[n for n in names if n not in long_files]
'''+s[a:]
s=s.replace("harness_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),", "harness_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(), adapter_sha256=hashlib.sha256((ROOT/'tests/platform_adapt.py').read_bytes()).hexdigest(), compiler_specs_sha256=hashlib.sha256((ROOT/'vim-utf8.specs').read_bytes()).hexdigest(),")
p.write_text(s)
script='''set nocompatible
set encoding=cp932 fileformat=dos fileformats=dos,unix showmode noswapfile nomore
nnoremap s <Cmd>write! A:\\JPSAVE.TXT<CR>
nnoremap p <Cmd>write! A:\\JPEDIT.TXT<CR>
nnoremap r <Cmd>edit! A:\\JPEDIT.TXT<CR>
nnoremap q <Cmd>qa!<CR>
autocmd VimLeavePre * call writefile([v:errmsg, &encoding], 'A:\\JPSTATE.LOG')
let v:errmsg=''
startinsert
'''
(r/'tests/japanese/JPNTEST-final.EX').write_bytes(script.replace('\n','\r\n').encode('ascii'))
Path('E:/X68_DEV/shared/JPNTEST.EX').write_bytes((r/'tests/japanese/JPNTEST-final.EX').read_bytes())
