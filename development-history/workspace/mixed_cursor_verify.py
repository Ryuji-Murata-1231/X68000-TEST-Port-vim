"""Verify archived native test artifacts; never writes to or controls XM6."""
from pathlib import Path
import hashlib
import json

root = Path(__file__).resolve().parent
result = json.loads((root / 'results.json').read_text(encoding='utf-8'))
expected = [
    ('01-input', ['日本語a1ｶﾅ', 'ｶﾅb2漢字']),
    ('02-delete-wide', ['日本語a1ｶﾅ', 'ｶﾅb2字']),
    ('03-delete-kana', ['日本語a1ｶﾅ', 'ｶb2字']),
    ('04-delete-ascii', ['日本語a1ｶﾅ', 'ｶ2字']),
    ('05-split-kana', ['日本語a1ｶﾅ', 'ｶ', '2字']),
    ('06-split-wide', ['日本語', 'a1ｶﾅ', 'ｶ', '2字']),
    ('07-reopened', ['日本語', 'a1ｶﾅ', 'ｶ', '2字']),
]
for (stage, lines), record in zip(expected, result['saved_stages'], strict=True):
    data = (root / (stage + '.txt')).read_bytes()
    assert data == ('\r\n'.join(lines) + '\r\n').encode('cp932'), stage
    assert record['stage'] == stage
    assert record['size'] == len(data)
    assert record['sha256'] == hashlib.sha256(data).hexdigest()
    assert record['hex'] == data.hex(' ')
assert (root / '06-split-wide.txt').read_bytes() == (root / '07-reopened.txt').read_bytes() == (root / 'OUT.TXT').read_bytes()
state = json.loads((root / 'STATE.LOG').read_text(encoding='utf-8'))
assert state == result['final_state']
assert state['lines'] == expected[-1][1]
assert [state[k] for k in ('line', 'bytecol', 'virtcol')] == [2, 3, 3]
assert state['encoding'] == 'cp932' and state['fileformat'] == 'dos'
assert state['error'] == state['warning'] == '' and state['modified'] == 0
keys = (root / 'KEYS.LOG').read_bytes()
assert keys.startswith(b'i' + '日本語a1ｶﾅ\rｶﾅb2漢字'.encode('cp932'))
assert keys.endswith(b':e\r:w\r:so s\r:q\r')
assert len(keys) == result['keylog_bytes']
manifest = json.loads((root / 'manifest.json').read_text(encoding='utf-8'))
for name, digest in manifest.items():
    assert hashlib.sha256((root / name).read_bytes()).hexdigest() == digest, name
print(f'PASS: 7 saved stages, native buffer/key log and {len(manifest)} artifact hashes')
