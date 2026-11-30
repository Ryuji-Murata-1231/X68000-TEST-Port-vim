"""Verify preserved XM6 live Japanese search/substitute/undo/redo evidence."""
from pathlib import Path
import hashlib
import json
import sys

root=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent
original='日本語\r\n日本語\r\nかな\r\n'.encode('cp932')
replaced='国語\r\n国語\r\nかな\r\n'.encode('cp932')
assert (len(original),len(replaced))==(22,18)
records=[json.loads(s) for s in (root/'META.LOG').read_text(encoding='ascii').splitlines()]
assert [r['step'] for r in records]==list(range(1,10))
positions=[(1,1),(3,3),(1,1),(2,1),(2,1),(1,1),(1,1),(1,1),(1,1)]
undos=[0,1,1,1,2,1,2,2,3]
modified=[1,1,1,1,1,1,1,0,0]
checks=[]
for i,r in enumerate(records,1):
    expected=b'\r\n' if i==1 else original if i in (2,3,4,6) else replaced
    data=(root/f'IS{i:02}.TXT').read_bytes()
    assert data==expected, f'buffer mismatch at step {i}'
    assert tuple(r['cursor'][1:3])==positions[i-1], i
    assert r['lines']==(1 if i==1 else 3), i
    assert r['undo']==undos[i-1] and r['modified']==modified[i-1], i
    assert r['encoding']==r['fileencoding']=='cp932' and r['fileformat']=='dos', i
    assert r['errmsg']=='', i
    data.decode('cp932',errors='strict')
    checks.append({'step':i,'status':'PASS','bytes':len(data),'metadata':r})
assert (root/'OUTPUT.TXT').read_bytes()==replaced
assert (root/'EXIT.LOG').read_bytes().splitlines()==[b'',b'cp932',b'cp932',b'dos']
script=(root/'INIT.EX').read_text(encoding='cp932')
assert [line for line in script.splitlines() if not line.isascii()]==['nnoremap f /日本語','nnoremap s :%s/日本語/国語/g']
assert 'setline(' not in script and 'append(' not in script and 'startinsert' in script
assert not (root/'INPUT.TXT').exists()
digest=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
target_hash='c2e520f1016e1cab8ecdb00c5a7e3c19c42981e92adfd75d5e258218474d83d6'
project=Path(r'E:\X68_DEV\projects\vim')
assert digest(project/'vim.x')==target_hash
assert digest(Path(r'E:\X68_DEV\shared\vim.x'))==target_hash
assert json.loads((project/'tests/upstream-suite/verification.json').read_text(encoding='utf-8'))['vim_x_sha256']==target_hash
files={p.name:{'bytes':p.stat().st_size,'sha256':digest(p)} for p in sorted(root.iterdir())
       if p.is_file() and p.name not in ('README.md','results.json','verify.py')}
result={'date':'2026-11-30','timezone':'Asia/Tokyo','status':'PASS',
        'environment':{'emulator':'XM6 TypeG 3.38','model':'EXPERT','clock_mhz':10,'ram_mb':12,'os':'Human68k 3.02','ime':'ASK68K 3.02','encoding':'cp932','fileformat':'dos'},
        'vim_x_sha256':target_hash,'same_binary_as_upstream_suite':True,
        'live_input':{'empty_buffer_start':True,'prepared_input_file':False,'input_method':'software keyboard clicks; ASK68K roman input, conversion and commit','lines':['日本語','日本語','かな']},
        'search_positions_verified':[[1,1],[2,1]],'global_substitution_matches':2,
        'one_undo_restores_original_exactly':True,'one_redo_restores_replacement_exactly':True,
        'saved_and_reopened_exact_match':True,'saved_bytes':len(replaced),'saved_hex':replaced.hex(' '),
        'all_errmsg_empty':True,'checks':checks,'files':files}
(root/'results.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print('PASS: 9 stages; live input 22 bytes; two-line search/substitute; Undo exact original; Redo exact replacement; saved/reopened 18 bytes; no errors; binary identity')
