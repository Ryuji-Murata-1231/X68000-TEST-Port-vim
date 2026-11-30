"""Verify preserved native XM6 Japanese editing evidence; no guest execution."""
import hashlib
import json
import sys
from pathlib import Path

root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent
sha = lambda data: hashlib.sha256(data).hexdigest()
original = ('日本語の編集テスト。\r\n二行目も日本語です。\r\n'
            'かなカナABCと漢字。\r\n最後の行です。\r\n').encode('cp932')
replaced = original.decode('cp932').replace('日本語', '国語').encode('cp932')
char_deleted = original.decode('cp932').replace('かなカナABC', 'かなカABC').encode('cp932')
line_deleted = original.decode('cp932').replace('かなカナABCと漢字。\r\n', '').encode('cp932')
assert tuple(map(len, (original, replaced, char_deleted, line_deleted))) == (81, 77, 79, 60)
assert (root / 'INPUT.TXT').read_bytes() == original
records = [json.loads(s) for s in (root / 'META.LOG').read_text(encoding='ascii').splitlines()]
assert [r['step'] for r in records] == list(range(1, 18))
positions = [(1,1,2), (1,3,4), (2,3,4), (3,9,9), (3,7,8), (2,7,8),
             (3,7,7), (3,7,8), (3,1,2), (3,1,2), (1,1,2), (2,9,10),
             (2,1,2), (1,1,2), (1,1,2), (1,1,2), (1,1,2)]
undos = [0,0,0,0,0,0,1,0,2,0,0,0,3,0,3,3,0]
modified = [0,0,0,0,0,0,1,0,1,0,0,0,1,0,1,1,0]
checks = []
for i, record in enumerate(records, 1):
    data = (root / f'MS{i:02}.TXT').read_bytes()
    expected = char_deleted if i == 7 else line_deleted if i == 9 else replaced if i in (13,15,16,17) else original
    assert data == expected, f'buffer mismatch at step {i}'
    assert (record['cursor'][1], record['cursor'][2], record['virtcol']) == positions[i-1], i
    assert record['lines'] == (3 if i == 9 else 4), i
    assert record['undo'] == undos[i-1] and record['modified'] == modified[i-1], i
    assert record['errmsg'] == '' and record['encoding'] == 'cp932' and record['fileformat'] == 'dos', i
    assert record['fileencoding'] == ('' if i == 17 else 'cp932'), i
    data.decode('cp932', errors='strict')
    checks.append({'step':i, 'status':'PASS', 'bytes':len(data), 'cursor':positions[i-1], 'undo':undos[i-1], 'modified':modified[i-1]})
assert (root / 'OUTPUT.TXT').read_bytes() == replaced
assert (root / 'EXIT.LOG').read_bytes().splitlines() == [b'', b'cp932', b'', b'dos']
target_hash = 'c2e520f1016e1cab8ecdb00c5a7e3c19c42981e92adfd75d5e258218474d83d6'
project = Path(r'E:\X68_DEV\projects\vim')
assert sha((project / 'vim.x').read_bytes()) == target_hash
assert sha(Path(r'E:\X68_DEV\shared\vim.x').read_bytes()) == target_hash
assert json.loads((project / 'tests/upstream-suite/verification.json').read_text(encoding='utf-8'))['vim_x_sha256'] == target_hash
files = {p.name:{'bytes':p.stat().st_size,'sha256':sha(p.read_bytes())}
         for p in sorted(root.iterdir()) if p.is_file() and p.name not in ('results.json', 'README.md', 'verify.py')}
result = {'date':'2026-11-30', 'timezone':'Asia/Tokyo', 'status':'PASS',
          'environment':{'emulator':'XM6 TypeG 3.38', 'model':'EXPERT', 'clock_mhz':10, 'ram_mb':12, 'os':'Human68k 3.02', 'encoding':'cp932', 'fileformat':'dos'},
          'vim_x_sha256':target_hash, 'same_binary_as_upstream_suite':True,
          'native_ui_operations':True, 'host_prepared_input_fixture':True,
          'checks':checks, 'saved_output_exact_match':True, 'reopened_buffer_exact_match':True,
          'exit_errmsg_empty':True, 'files':files}
(root / 'results.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
print('PASS: 17 native XM6 snapshots, cursor/undo/error metadata, CP932/CRLF output and reopened buffer, binary identity')
