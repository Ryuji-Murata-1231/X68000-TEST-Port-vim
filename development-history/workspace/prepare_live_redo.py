from pathlib import Path
shared=Path(r'E:\X68_DEV\shared')
root=shared/'JPUNDO'
root.mkdir(exist_ok=True)
assert not (root/'INIT.EX').exists(), 'Preserve existing evidence'
script=(shared/'JPINPUT/INIT.EX').read_text(encoding='ascii').replace('JPINPUT','JPUNDO').replace('JPLiveSnap','JPRedoSnap')
script=script.replace('nnoremap w :write','nnoremap f /日本語\nnnoremap s :%s/日本語/国語/g\nnnoremap w :write')
(root/'INIT.EX').write_bytes(script.replace('\n','\r\n').encode('cp932'))
(shared/'U.BAT').write_bytes(b'VIM.X -u NONE -i NONE -n -S A:\\JPUNDO\\INIT.EX\r\n')
assert not (root/'OUTPUT.TXT').exists()
print('Prepared empty buffer and diagnostic/command-entry mappings; no input text file')
