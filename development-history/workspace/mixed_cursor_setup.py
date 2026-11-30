from pathlib import Path
import json,hashlib,shutil
p=Path('E:/X68_DEV/projects/vim');shared=Path('E:/X68_DEV/shared');o=p/'tests/cursor-visibility/mixed-input';o.mkdir(exist_ok=True)
work=shared/'MIXCUR';assert not work.exists();assert not (shared/'MX.BAT').exists();work.mkdir()
batch=b'CD A:\\MIXCUR\r\nA:\\VIM.X -w A:\\MIXCUR\\KEYS.LOG A:\\MIXCUR\\OUT.TXT\r\n'
(shared/'MX.BAT').write_bytes(batch);(o/'MX.BAT').write_bytes(batch)
diag="call writefile([json_encode({'lines':getline(1,'$'),'line':line('.'),'bytecol':col('.'),'virtcol':virtcol('.'),'encoding':&encoding,'fileencoding':&fileencoding,'fileformat':&fileformat,'term':&term,'error':v:errmsg,'warning':v:warningmsg,'modified':&modified,'vi':str2list(&t_vi),'ve':str2list(&t_ve)})], 'STATE.LOG', 'a')\n"
(work/'S').write_text(diag,encoding='ascii',newline='\n');(o/'STATE.EX').write_text(diag,encoding='ascii',newline='\n')
meta=dict(vim_x_sha256=hashlib.sha256((p/'vim.x').read_bytes()).hexdigest(),shared_x_sha256=hashlib.sha256((shared/'vim.x').read_bytes()).hexdigest(),input_method='XM6 software keyboard + ASK68K 3.02; no paste, mappings, or input replay',initial_file_exists=(work/'OUT.TXT').exists())
assert meta['vim_x_sha256']==meta['shared_x_sha256'] and not meta['initial_file_exists']
(o/'environment.json').write_text(json.dumps(meta,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
shutil.copy2(shared/'ASK/VIMJPN.ASK',o/'VIMJPN.ASK')
print('Created empty test directory and key-output-only launcher; no text fixture created')
