from pathlib import Path
import hashlib
import json
import subprocess

root=Path('/e/X68_DEV/projects/vim')
work=root/'tests/upstream-suite/toolcheck'
work.mkdir(exist_ok=True)
data=b'X\x00\r\n\x1a\x80\xff\n'
(work/'input.bin').write_bytes(data)
run=[str(root/'tools/run68.exe'),str(root/'t/src/xxd.x')]
results=[]
for args in [['-p','input.bin','output.hex'],['-r','-p','output.hex','roundtrip.bin']]:
    proc=subprocess.run(run+args,cwd=work,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
    assert proc.returncode==0, (proc.returncode,proc.stdout)
    results.append(dict(args=args,exit_code=proc.returncode,output=proc.stdout.decode('ascii',errors='replace')))
assert (work/'roundtrip.bin').read_bytes()==data
record=dict(roundtrip='PASS',input_hex=data.hex(),xxd_x_sha256=hashlib.sha256((root/'t/src/xxd.x').read_bytes()).hexdigest(),runs=results)
(work/'results.json').write_text(json.dumps(record,indent=2)+'\n')
print(json.dumps(record,indent=2))
