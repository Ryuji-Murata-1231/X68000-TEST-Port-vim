from pathlib import Path
import shutil,hashlib,json
root=Path('/e/X68_DEV')
test=root/'projects/vim/tests/japanese'
test.mkdir(parents=True,exist_ok=True)
shared=root/'shared'
config=shared/'CONFIG.SYS'
backup=test/'CONFIG-before.SYS'
if not backup.exists(): shutil.copy2(config,backup)
original=config.read_bytes()
line=b'DEVICE = A:\\SYS\\ASK68K.SYS /DA:\\DIC\\X68K.DIC /EA:\\ASK\\VIMJPN.ASK\r\n'
if b'ASK68K.SYS' not in original.upper(): config.write_bytes(original.rstrip(b'\r\n')+b'\r\n'+line)
(shared/'DIC').mkdir(exist_ok=True)
for name in ['X68K.DIC','POST.DIC','許諾条件.txt']:
 shutil.copy2(root/'disks/sxwin315-dictionary'/name,shared/'DIC'/name)
env=(shared/'ASK/ENV1.ASK').read_bytes().replace(b'BEGIN\t\t=CTRL+XF1',b'BEGIN\t\t=F1').replace(b'END\t\t=CTRL+XF1',b'END\t\t=F1')
(shared/'ASK/VIMJPN.ASK').write_bytes(env)
init='''set encoding=cp932 fileformat=dos showmode noswapfile nomore
nnoremap s :write! A:\\JPSAVE.TXT<CR>
nnoremap p :write! A:\\JPEDIT.TXT<CR>
nnoremap r :edit! A:\\JPEDIT.TXT<CR>
nnoremap q :qa!<CR>
autocmd VimLeavePre * call writefile([v:errmsg, &encoding], 'A:\\JPSTATE.LOG')
startinsert
'''
(shared/'JPNTEST.EX').write_bytes(init.replace('\n','\r\n').encode('ascii'))
(test/'JPNTEST.EX').write_text(init)
(test/'dictionary-source.json').write_text(json.dumps({'url':'http://retropc.net/x68000/software/sharp/sxwindow/SXWIN315.LZH','archive_sha256':hashlib.sha256((root/'downloads/SXWIN315.LZH').read_bytes()).hexdigest(),'X68K.DIC_sha256':hashlib.sha256((shared/'DIC/X68K.DIC').read_bytes()).hexdigest()},indent=2)+'\n')
print(config.read_text())
