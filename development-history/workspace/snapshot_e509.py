from pathlib import Path
import sys
import shutil
p=Path('E:/X68_DEV/shared/JPE509')
name=sys.argv[1]
assert name in ['N01.TXT','N02.TXT','N03.TXT','N04.TXT','N05.TXT']
word='日本語' if name in ['N01.TXT','N03.TXT'] else '国語'
b=(p/'OUT.TXT').read_bytes()
assert b==(word+'\r\n'+word+'\r\n').encode('cp932'), b
assert not (p/name).exists()
shutil.copy2(p/'OUT.TXT',p/name)
print(name, len(b), 'bytes PASS')
