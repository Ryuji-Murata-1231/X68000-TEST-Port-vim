from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'os_x68k.c';s=p.read_text().replace('if (ms < 0) mch_exit(1);','if (ms != 0) read_error_exit();',1);p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text().replace("'test_plugin_glvs.vim']:","'test_plugin_glvs.vim','test_hardcopy.vim']:",1)
needle="        elif filename=='test_plugin_glvs.vim':"
insert="""        elif filename=='test_hardcopy.vim':
            # The option is a documented no-op in a --disable-printer build.
            # Upstream checks this feature in the other hardcopy tests too.
            text=text.replace('func Test_printoptions()\\n', 'func Test_printoptions()\\n  CheckFeature printer\\n',1)
"""
assert needle in s;s=s.replace(needle,insert+needle,1);p.write_text(s)
# Keep all copied-source tests operational in already-prepared test trees.
p=r/'tests/upstream_tests.py';s=p.read_text()
needle="    shutil.copytree(ROOT/'runtime',WORK/'runtime',dirs_exist_ok=True)"
# Log short work and relevant runner versions for reproduction.
s=s.replace("vim_x_sha256=hashlib.sha256((ROOT/'vim.x').read_bytes()).hexdigest()", "vim_x_sha256=hashlib.sha256((ROOT/'vim.x').read_bytes()).hexdigest(), run68_sha256=hashlib.sha256((ROOT/'tools/run68.exe').read_bytes()).hexdigest(), harness_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(), work_guest=winpath(WORK), work_stored=str(ROOT/'t')")
p.write_text(s)
