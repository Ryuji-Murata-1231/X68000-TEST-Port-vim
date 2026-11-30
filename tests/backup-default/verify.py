"""Check preserved native XM6 evidence and the related upstream test events."""
from pathlib import Path
import hashlib
import json
from collections import Counter

root=Path(__file__).resolve().parent
jp=root/'xm6'
sha=lambda b:hashlib.sha256(b).hexdigest()
binary='93de591254edf4f6cd32637cb914569b099a2b49b2af7a618985fbeaefb4843d'
checks=[]
for name in ['N01.TXT','N02.TXT','N03.TXT','N04.TXT','N05.TXT','OUT.TXT']:
    word='日本語' if name in ['N01.TXT','N03.TXT'] else '国語'
    actual=(jp/name).read_bytes()
    assert actual==(word+'\r\n'+word+'\r\n').encode('cp932'),name
    checks.append(dict(file=name,bytes=len(actual),sha256=sha(actual),status='PASS'))
raw=(jp/'KEYS.LOG').read_bytes()
ignore=bytes.fromhex('80 fd 35')
assert raw.count(ignore)==1
expected=(':set bex?\ri日本語\r日本語\x1b:w\r/日本語\rn'
          ':%s/日本語/国語/g\r:w\ru:w\r\x12:w\r:e\r:w\r:q\r').encode('cp932')
assert raw.replace(ignore,b'')==expected
readable=raw.replace(ignore,b'<K_IGNORE>').decode('cp932')
readable=readable.replace('\x1b','<Esc>').replace('\x12','<Ctrl-R>').replace('\r','<Return>\n')
(jp/'KEYS-readable.txt').write_text(readable,encoding='utf-8')
batch=(jp/'Y.BAT').read_bytes().decode('ascii').strip()
assert batch==('VIM.X -u NONE -i NONE -n -w A:\\JPE509\\KEYS.LOG --cmd '
               '"set nocompatible encoding=cp932 fileencoding=cp932 '
               'fileformat=dos showmode ruler nomore" A:\\JPE509\\OUT.TXT')
screens=sorted(jp.glob('xm6-e509-*.jpg'))
assert len(screens)==22
check=json.loads((root/'check-results.json').read_text(encoding='utf-8'))
assert check['count']==19 and 'backup_default' in check['passed']
assert check['vim_x_sha256']==binary
before=(root/'before-names.txt').read_text(encoding='utf-8').replace('\\','/')
after=(root/'after-names.txt').read_text(encoding='utf-8').replace('\\','/')
for mode in ['auto','yes','no']:
    assert f'bdef/{mode}/three.txt~' in before
    assert f'bdef/{mode}/three.tx~' in after
assert 'three.txt~' not in after
records=json.loads((root/'upstream/attempts.json').read_text(encoding='utf-8'))
assert {r['file'] for r in records}=={f'test_{n}.vim' for n in ['backup','writefile','undo','ex_undo','substitute']}
counts=Counter()
files=[]
for r in records:
    assert r['exit_code']==0
    events=r['events']
    discovered=[e for e in events if e['event']=='discovered']
    assert len(discovered)==1 and not discovered[0]['source_errors']
    ends=[e for e in events if e['event']=='end']
    assert {e['test'] for e in ends}==set(discovered[0]['tests'])
    finish=[e for e in events if e['event']=='finish']
    assert len(finish)==1 and finish[0]['fail']==0 and not finish[0]['pending_errors'] and not finish[0]['errors']
    for e in ends:
        assert not e['errors']
        counts['SKIP' if e['skipped'] else 'PASS']+=1
        if e['skipped']: assert e['reason']
    files.append(dict(file=r['file'],exit_code=0,completed=len(ends),
                      skipped=[dict(test=e['test'],reason=e['reason']) for e in ends if e['skipped']]))
result=dict(date='2026-11-30',timezone='Asia/Tokyo',status='PASS',vim_x_sha256=binary,
            old_vim_x_sha256=sha((root/'before.x').read_bytes()),
            fix='buf_modname: ptrlen - (e - retval) -> ptrlen - (e - ptr)',
            regression=dict(before='FAIL: three.txt~ in all three backupcopy modes',after='PASS',
                            cases=12,backupcopy=['auto','yes','no'],extension_lengths=[0,1,2,3]),
            make_check=dict(status='PASS',count=19),
            upstream_related=dict(status='PASS',files=files,cases=dict(counts),full_suite_rerun=False),
            xm6=dict(status='PASS',environment='XM6 TypeG 3.38 / EXPERT / 10MHz / 12MiB / Human68k 3.02 / ASK68K 3.02',
                     backupext='~ (unchanged default)',writebackup=True,backup=False,
                     mappings=False,init_script=False,autocmd=False,key_script_input=False,clipboard=False,
                     input='Native software keyboard clicks; all Japanese words newly entered via ASK68K',
                     checks=checks,key_log_bytes=len(raw),key_log_sha256=sha(raw),
                     key_sequence='PASS',ignored_internal_events=1,e509_observed=False,
                     screenshots=[dict(file=x.name,sha256=sha(x.read_bytes())) for x in screens]),
            limits=['Two short CP932/CRLF lines; not physical hardware or a cross-line regular expression',
                    'Full 323-file suite result remains the earlier binary result; five related upstream files rerun here'])
(root/'results.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print('PASS: XM6 6 byte comparisons, key sequence, 22 screenshots; make check 19; related upstream',dict(counts))
