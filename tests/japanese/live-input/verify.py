"""Check archived evidence from native XM6 live Japanese input."""
from pathlib import Path
import hashlib
import json
import sys

root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent
stages = ['', '日本語\r\n漢字\r\nかな', '日本語漢字\r\nかな',
          '本語漢字\r\nかな', '本語漢字\r\nかな', '本語漢字\r\nかな']
positions = [(1,1), (3,3), (1,7), (1,1), (1,1), (1,1)]
undo = [0,1,2,3,3,4]
modified = [1,1,1,1,0,0]
records = [json.loads(s) for s in (root/'META.LOG').read_text(encoding='ascii').splitlines()]
assert [r['step'] for r in records] == list(range(1,7))
checks = []
for i, (text, r) in enumerate(zip(stages,records),1):
    data = (root/f'IS{i:02}.TXT').read_bytes()
    assert data == (text+'\r\n').encode('cp932'), f'buffer {i}'
    assert r['lines'] == len(text.split('\r\n')), i
    assert tuple(r['cursor'][1:3]) == positions[i-1], i
    assert r['undo'] == undo[i-1] and r['modified'] == modified[i-1], i
    assert r['encoding'] == r['fileencoding'] == 'cp932' and r['fileformat'] == 'dos', i
    assert r['errmsg'] == '', i
    checks.append({'step':i,'status':'PASS','bytes':len(data),'metadata':r})
expected = (stages[-1]+'\r\n').encode('cp932')
assert len(expected) == 16
assert (root/'OUTPUT.TXT').read_bytes() == expected
assert (root/'EXIT.LOG').read_bytes().splitlines() == [b'', b'cp932', b'cp932', b'dos']
init = (root/'INIT.EX').read_bytes()
assert init.isascii(), 'diagnostic script contains no Japanese text'
assert b'getline(' in init and b'setline(' not in init and b'append(' not in init
assert not (root/'INPUT.TXT').exists(), 'no prepared input fixture used'
digest = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
target_hash = 'c2e520f1016e1cab8ecdb00c5a7e3c19c42981e92adfd75d5e258218474d83d6'
project = Path(r'E:\X68_DEV\projects\vim')
assert digest(project/'vim.x') == target_hash
assert digest(Path(r'E:\X68_DEV\shared\vim.x')) == target_hash
assert json.loads((project/'tests/upstream-suite/verification.json').read_text(encoding='utf-8'))['vim_x_sha256'] == target_hash
files = {p.name:{'bytes':p.stat().st_size,'sha256':digest(p)} for p in sorted(root.iterdir())
         if p.is_file() and p.name not in ('README.md','results.json','verify.py')}
result = {'date':'2026-11-30','timezone':'Asia/Tokyo','status':'PASS',
          'environment':{'emulator':'XM6 TypeG 3.38','model':'EXPERT','clock_mhz':10,'ram_mb':12,'os':'Human68k 3.02','ime':'ASK68K 3.02','encoding':'cp932','fileformat':'dos'},
          'vim_x_sha256':target_hash,'same_binary_as_upstream_suite':True,
          'live_input':{'empty_buffer_start':True,'prepared_input_file':False,'input_method':'software keyboard clicks; ASK68K roman input, conversion and commit','ime_enabled_during_newlines':True,'lines':['日本語','漢字','かな']},
          'checks':checks,'saved_and_reopened_exact_match':True,'saved_bytes':16,
          'saved_hex':expected.hex(' '),'exit_errmsg_empty':True,'files':files}
(root/'results.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print('PASS: empty start; native three-line input; join; character edit; save/reopen; CP932/CRLF; no errors; binary identity')
