from pathlib import Path
import subprocess
r=Path('/e/X68_DEV/projects/vim');td=r/'build/diff'
cases=[(b'a\nb\nc\n',b'a\nx\nc\n',[],b'2c2'),(b'a\n',b'a\nb\n',[],b'1a2'),(b'a\nb\n',b'a\n',[],b'2d1'),(b'A B\n',b'a  b\n',['-bi'],b''),(b'a\n',b'a \n',['-Z'],b'')]
for i,(a,b,args,header) in enumerate(cases):
 (td/'A.TXT').write_bytes(a);(td/'B.TXT').write_bytes(b)
 p=subprocess.run([str(r/'tools/run68.exe'),str(r/'tools/diff.x'),*args,'A.TXT','B.TXT'],cwd=td,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
 print(i,p.returncode,p.stdout)
 assert p.returncode==(1 if header else 0)
 assert (p.stdout.splitlines()[0] if p.stdout else b'')==header
