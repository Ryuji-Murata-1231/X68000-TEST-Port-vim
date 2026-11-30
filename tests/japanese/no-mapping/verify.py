"""Verify preserved output from a manual XM6/ASK68K session; sends no input."""
from pathlib import Path
import hashlib
import json
import sys

root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent
sha = lambda b: hashlib.sha256(b).hexdigest()
original = '日本語\r\n日本語\r\n'.encode('cp932')
replaced = '国語\r\n国語\r\n'.encode('cp932')
expected = {
    'N01.TXT': original, 'BEFORE.TXT': original,
    'N02.TXT': replaced, 'N03.TXT': original,
    'N04.TXT': replaced, 'N05.TXT': replaced, 'OUT.TXT': replaced,
}
checks = []
for name, want in expected.items():
    got = (root / name).read_bytes()
    assert got == want, f'{name}: unexpected saved bytes: {got!r}'
    checks.append(dict(file=name, bytes=len(got), encoding='cp932', newline='CRLF',
                       text=got.decode('cp932'), sha256=sha(got), status='PASS'))

keys = (root / 'KEYS.LOG').read_bytes()
# build/src/keymap.h: KS_EXTRA=253, KE_IGNORE=53 (0x35), K_IGNORE.
# Preserve the raw stream; remove exactly the one observed ignored event only
# for comparing the actual editing commands.
ignored = bytes.fromhex('80 fd 35')
assert keys.count(ignored) == 1
expected_keys = (':map\r:map!\ri日本語\r日本語\x1b:w\r/日本語\rn'
                 ':%s/日本語/国語/g\r:w\r:set bex=.bak\r:w\ru:w\r'
                 '\x12:w\r:e\r:w\r:q\r').encode('cp932')
assert keys.replace(ignored, b'') == expected_keys, 'Unexpected actual key stream'
readable = keys.replace(ignored, b'<K_IGNORE>').decode('cp932')
readable = readable.replace('\x1b', '<Esc>').replace('\x12', '<Ctrl-R>')
readable = readable.replace('\r', '<Return>\n')
(root / 'KEYS-readable.txt').write_text(readable, encoding='utf-8')
launch = (root / 'N.BAT').read_bytes().decode('ascii').strip()
assert launch == ('VIM.X -u NONE -i NONE -n -w A:\\JPNOMAP\\KEYS.LOG --cmd '
                  '"set nocompatible encoding=cp932 fileencoding=cp932 '
                  'fileformat=dos showmode ruler nomore" A:\\JPNOMAP\\OUT.TXT')
screens = sorted(root.glob('xm6-nomap-*.jpg'))
assert len(screens) == 27, f'{len(screens)} screenshots'
binary_sha = 'c2e520f1016e1cab8ecdb00c5a7e3c19c42981e92adfd75d5e258218474d83d6'
result = dict(
    date='2026-11-30', timezone='Asia/Tokyo', status='PASS_WITH_SETTING',
    environment='XM6 TypeG 3.38 / EXPERT / 10 MHz / 12 MiB / Human68k 3.02 / ASK68K 3.02',
    vim_version='9.2.1428', upstream_commit='afbacaf4176261df7fb95e46610b6b26d3429860',
    vim_x_sha256=binary_sha,
    method=dict(native_input='XM6 software keyboard clicks and ASK68K conversion',
                body_and_search_and_both_substitute_words='newly typed via ASK68K',
                mappings=False, initialization_script=False, autocmd=False,
                input_key_script=False, clipboard=False,
                key_log='Vim -w output log, not -s script input'),
    backup_issue=dict(default_write='E509 on first overwrite',
                      old_disk_contents_preserved=True,
                      workaround=':set bex=.bak', force_write_used=False,
                      source_fixed=False,
                      scope='Observed on A: WindrvXM; general backup naming root cause not traced'),
    checkpoints=checks,
    key_record=dict(bytes=len(keys), sha256=sha(keys), command_sequence='PASS',
                    ignored_internal_events=1, ignored_code='80 fd 35 = K_IGNORE'),
    screenshots=[dict(file=p.name, sha256=sha(p.read_bytes())) for p in screens],
    limits=['Two short CP932 lines, not a cross-line regular expression',
            'Not physical hardware or other IMEs',
            'No source rebuild or upstream suite rerun in this validation'],
)
(root / 'results.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
print(f'PASS_WITH_SETTING: {len(checks)} byte comparisons; actual key sequence PASS; {len(screens)} screenshots')
