#!/usr/bin/env python3
"""Summarize upstream runner events without treating failures as skips."""
from pathlib import Path
from collections import Counter, defaultdict
import csv
import json
import hashlib
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'tests/upstream-suite'

def reason_group(reason):
    reason = reason.lower()
    if any(x in reason for x in ['12 mib', '12 mb', '268435466', '200000 completion', '65535 dictionaries']):
        return '本構成12 MiBのメモリ上限（個別の代替検査はFIXES.md参照）'
    if any(x in reason for x in ['18+3', 'three-byte extension', 'eleven-byte extension', 'filename;']):
        return 'Human68kのファイル名・文字制限（原文を参照）'
    if any(x in reason for x in ['gui', 'x11', 'wayland', 'two clipboards', 'clipboard']):
        return 'GUI・OS クリップボード（要求範囲外／Human68k 標準 API なし）'
    if any(x in reason for x in ['terminal', 'screendump', 'channel', 'job feature', 'job_start', 'clientserver', 'netbeans', 'socket']):
        return 'PTY・非同期 job/channel 等（現行 Human68k/Newlib 構成に API なし）'
    if any(x in reason for x in ['only works on', 'only works in', 'requires unix', 'only supports unix']):
        return '別 OS 固有のテスト（Human68k は Unix/Windows/macOS ではない）'
    if any(x in reason for x in ['program', 'executable', 'python command', 'python not', 'shell command', 'command not available']):
        return '外部プログラム要件（未導入／実行検出・シェル連携の制限）'
    if any(x in reason for x in ['timers', 'reltime', 'startuptime', 'profile']):
        return 'タイマ・計時・プロファイル関連の個別条件（原文を参照）'
    if any(x in reason for x in ['feature missing', 'not supported', 'function missing', 'option not', 'command not']):
        return 'ビルド機能が無効（OS 上永久に実装不可能という意味ではない）'
    return '上流の個別条件（原文を参照）'

def summarize(records=None):
    manifest = json.loads((OUT / 'manifest.json').read_text(encoding='utf-8'))
    if records is None:
        records = json.loads((OUT / 'attempts.json').read_text(encoding='utf-8'))
    by_file = defaultdict(list)
    for rec in records:
        by_file[rec['file']].append(rec)
    file_results, cases, skipped_files = [], [], []
    for name in manifest['names']:
        file = name + ('.in' if re.fullmatch(r'test\d+', name) else '.vim')
        attempts = by_file[file]
        if not attempts:
            file_results.append(dict(file=file, status='NOT_RUN', reason='No attempt recorded'))
            continue
        if attempts[0].get('old_style'):
            rec = dict(attempts[0])
            actual_path = OUT / 'logs' / (name + '.actual')
            actual = actual_path.read_bytes() if actual_path.exists() else None
            if rec['actual_sha256'] is None:
                actual = None
            elif actual is None or hashlib.sha256(actual).hexdigest() != rec['actual_sha256']:
                raise RuntimeError('Old-style evidence hash mismatch: ' + file)
            expected = (ROOT / '../../sources/vim/src/testdir' / (name + '.ok')).read_bytes()
            rec['passed_raw_bytes'] = rec.get('passed_raw_bytes',rec['passed'])
            rec['comparison'] = 'CRLF -> LF, following upstream Make_mvc.mak output conversion'
            rec['passed'] = rec['exit_code'] == 0 and actual is not None and (actual == expected or actual.replace(b'\r\n',b'\n') == expected)
            rec['status'] = 'PASS' if rec['passed'] else ('TIMEOUT' if rec['exit_code'] == 'timeout' else 'FAIL')
            rec['reason'] = '' if rec['passed'] else ('Host watchdog; unresolved, not an OS-impossible skip' if rec['status']=='TIMEOUT' else 'Actual output differs or is missing; raw output preserved')
            file_results.append(rec)
            cases.append(dict(file=file, test='old-style', status=rec['status'], reasons=[rec['reason']] if rec['reason'] else []))
            continue
        discovered = set()
        completed = {}
        source_errors, source_skips, process_issues = [], [], []
        for attempt in attempts:
            ev = attempt.get('events', [])
            active = None
            for e in ev:
                if e['event'] == 'discovered':
                    discovered.update(t for t in e['tests'] if t)
                    source_errors.extend(e['source_errors'])
                    source_skips.extend(e['source_skipped'])
                elif e['event'] == 'begin':
                    active = e['test']
                elif e['event'] == 'end':
                    reasons = e['errors'] or ([e['reason']] if e['skipped'] else [])
                    completed.setdefault(e['test'], dict(file=file, test=e['test'], status='FAIL' if e['errors'] else ('SKIP' if e['skipped'] else 'PASS'), reasons=reasons))
                    active = None
                elif e['event'] == 'finish' and active:
                    if active == 'Test_zz_quit_detected()' and not e.get('pending_errors'):
                        completed.setdefault(active, dict(file=file, test=active, status='PASS', reasons=['Upstream intentional quit-detection test']))
                    else:
                        completed.setdefault(active, dict(file=file, test=active, status='ABORT', reasons=e.get('pending_errors') or e.get('errors') or ['Vim exited inside test']))
                    active = None
            if active:
                status = 'TIMEOUT' if attempt['exit_code'] == 'timeout' else 'ABORT'
                completed.setdefault(active, dict(file=file, test=active, status=status, reasons=[f'Process ended before test completion: exit={attempt["exit_code"]}; no progress limit={manifest["timeout"]}s']))
            for test in {e['test'] for e in ev if e['event']=='begin'}:
                if test not in completed:
                    completed[test]=dict(file=file,test=test,status='ABORT',reasons=['Test began, but emitted no completion record before the runner continued to another test or finalization'])
            if not any(e['event']=='finish' for e in ev):
                process_issues.append(dict(attempt=attempt['attempt'], exit_code=attempt['exit_code'], active_test=active))
        for test in discovered - completed.keys():
            completed[test] = dict(file=file, test=test, status='NOT_RUN', reasons=['Discovered by upstream runner, but not reached before runner exit'])
        these = list(sorted(completed.values(), key=lambda c:c['test']))
        cases.extend(these)
        counts = dict(Counter(c['status'] for c in these))
        source_errors = list(dict.fromkeys(source_errors))
        source_skips = list(dict.fromkeys(source_skips))
        conditional_skip=False
        if file=='test_expand_dllpath.vim' and not these and not source_errors and not process_issues:
            # This upstream file does not throw Skipped; it generates Test_
            # functions only for enabled *dll options.  None exist here.
            source_skips=['SOURCE CONDITION: luadll/perldll/pythondll/pythonthreedll/rubydll/tcldll option not supported; upstream s:generate_test_if_exists() generated no Test_ functions']
            conditional_skip=True
        bad = any(c['status'] in {'FAIL','ABORT','TIMEOUT','NOT_RUN'} for c in these)
        if bad or source_errors or process_issues:
            status='FAIL'
        elif counts.get('PASS'):
            status='PASS'
        elif source_skips or counts.get('SKIP'):
            status='SKIP'
        else:
            status='INCOMPLETE'
        file_results.append(dict(file=file, status=status, counts=counts, source_errors=source_errors, source_skips=source_skips, source_conditional_skip=conditional_skip, process_issues=process_issues, attempts=len(attempts)))
        if name=='test_options_all' and not manifest.get('option_generation',{}).get('generated',True):
            file_results[-1]['status']='INCOMPLETE'
            file_results[-1]['reason']='Upstream option-test generator failed: '+str(manifest['option_generation'])
        if source_skips:
            skipped_files.append(dict(file=file, reasons=source_skips))
    capabilities=json.loads((OUT/'capabilities.json').read_text()) if (OUT/'capabilities.json').exists() else None
    result = dict(date='2026-11-30', timezone='Asia/Tokyo', upstream=manifest['upstream'], vim_x_sha256=manifest['vim_x_sha256'], capabilities=capabilities,
                  environment='MC68000 / elf2x68k Newlib / project run68x / 12 MB RAM',
                  file_counts=dict(Counter(f['status'] for f in file_results)), case_counts=dict(Counter(c['status'] for c in cases)),
                  attempted_files=len(by_file), planned_files=len(manifest['names']),
                  option_generation=manifest.get('option_generation'), excluded=manifest['excluded'], files=file_results, cases=cases)
    (OUT / 'results.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n',encoding='utf-8')
    with (OUT/'cases.csv').open('w',encoding='utf-8-sig',newline='') as handle:
        writer=csv.writer(handle)
        writer.writerow(['file','function','status','reason'])
        for c in cases:
            writer.writerow([c['file'],c['test'],c['status'],'\n'.join(c['reasons'])])
        for f in skipped_files:
            writer.writerow([f['file'],'(source-time skip)','SKIP','\n'.join(f['reasons'])])
    skip_reasons = Counter()
    for c in cases:
        if c['status']=='SKIP':
            skip_reasons.update(c['reasons'])
    for f in skipped_files:
        skip_reasons.update(f['reasons'])
    categories=Counter()
    for r,count in skip_reasons.items():
        categories[reason_group(r)]+=count
    failed_files=[f for f in file_results if f['status'] not in {'PASS','SKIP'}]
    lines=['# Vim 上流テストスイート実行結果','',
        '確認日: 2026-11-30（日本時間）。'+('全対象ファイルは PASS または理由付き SKIP。make test は成功。' if not failed_files else '未解決の失敗あり。make test は非ゼロ終了。失敗を OS 理由のスキップへ読み替えない。'),'',
        '## 実行条件','',
        f'- Vim {manifest["upstream"]["version"]}, `{manifest["upstream"]["commit"]}`。',
        f'- vim.x SHA256: `{manifest["vim_x_sha256"]}`。',
        '- 実際の MC68000 / elf2x68k Newlib バイナリ、専用 run68x、12 MB RAM。ホスト版 Vim による代用なし。',
        f'- {len(manifest["names"])}ファイル、{manifest["jobs"]}ワーカー、関数イベントの無進捗制限{manifest["timeout"]}秒。オプション生成器もターゲット Vim で実行。',
        '- 通常モード -S runtest.vim で上流の assert とチェック関数を使用。TEST_MAY_FAIL は空。失敗関数の再試行による成功への置換なし。',
        '- 各ワーカー名は srcN/testdir。親子 Vim は実行開始時に固定した同一バイナリ。生成 X* フィクスチャは次のファイルの前に清掃。正式な上流 runtime と filetype.vim を使用。',
        '- 上流のテスト初期化は UTF-8。Human68k の画面が UTF-8 日本語を表示できるという意味ではない。',
        '- Human68k の改行・権限属性・ファイル名制限・DOS シェルに合わせるフィクスチャ差分と、長い判定ループの進捗記録を platform-tests.patch に保存。OS依存の期待値変更、メモリ内で同等条件を検査する追加ケースは FIXES.md に根拠を記載。失敗の無条件許可はしない。',
        '- 旧形式 .in は上流 dotest.in で実行。比較時の CRLF→LF 正規化と生データ・ハッシュを保持。',
        '- 過去の失敗は ../baseline-before-fixes、途中の CPU 修正後の記録は ../iteration-cpu-only。現在の集計は attempts.json だけから生成。','',
        '## 集計','', '| 単位 | 判定 | 数 |','|---|---|---:|']
    for unit,counts in [('ファイル',result['file_counts']),('関数・旧形式ケース',result['case_counts'])]:
        for status,count in counts.items():
            lines.append(f'| {unit} | {status} | {count} |')
    lines+=['','PASS は上流 assert 成功、SKIP は実行時の理由付き条件判定。FAIL / ABORT / TIMEOUT / INCOMPLETE / NOT_RUN は未解決として終了判定に含める。プロセスの終了コード0だけでは成功にしない。','',
        '## 修正した原因','',
        '[修正記録](../FIXES.md) に再現証拠と変更を保存。CMPA.W の CCR、DOS_FILES の拡張子欄、EXEC のレジスタ・ハンドル、標準 DUP/DUP2、BIND シェル展開、DOS 構文のフィルタと引用符、末尾区切り付き stat、読み取り専用バックアップ削除、スタック、IOCS 計時、タイマの typeahead 通知を修正した。','',
        '## 実行できないもの・条件による除外','',
        '| 要件 | Human68k の条件 |','|---|---|',
        '| GUI | テキスト画面版という要求に従い含めない。 |',
        '| PTY、job/channel、非同期プロセス、:terminal、画面ダンプ | 標準 Human68k / この Newlib に fork、PTY、POSIX 非同期パイプがない。DOS EXEC は同期実行。 |',
        '| X11/Wayland、OS クリップボード、clientserver、Unix シグナル・ジョブ制御 | 対応する標準 OS API がない。 |',
        '| ACL、所有者・グループ、xattr、リンク | 通常の Human68k ファイルシステムはこれらの Unix 属性・リンク機構を持たない。読み取り専用属性を使用。 |',
        '| 巨大ファイル test_largefile | 4,000,000,000 byte を作成する手動専用テスト。Newlib off_t は符号付き32ビット。上流の通常対象にも含まれない。 |',
        '| 別 OS 固有試験 | CheckUnix / Windows / macOS 等の上流判定に従う。has(unix) は偽、has(human68k) は真。 |','',
        'Normal ビルドで無効なオプション機能、組み込み言語、未導入の外部ツールは永久的な実装不可能とは区別する。上流スキップの原文は cases.csv / results.json に全件記録。計時機能 reltime / timers は実装済み。',
        'test_expand_dllpath は対応 *dll オプションがない場合に関数を生成しない上流ソース条件として記録する。','',
        '| スキップ分類 | 記録数 |','|---|---:|']
    for category,count in categories.most_common():
        lines.append(f'| {category} | {count} |')
    lines+=['','## ファイル別の結果','', '| ファイル | 判定 | 関数内訳・読み込み時の理由 |','|---|---|---|']
    for f in file_results:
        detail=', '.join(f'{k}={v}' for k,v in f.get('counts',{}).items())
        reasons=f.get('source_errors',[])+f.get('source_skips',[])
        if f.get('process_issues'): reasons.append('PROCESS_ABORT='+str(len(f['process_issues'])))
        if f.get('reason'): reasons.append(f['reason'])
        detail+='; '+'; '.join(reasons) if reasons else ''
        detail=detail.replace('|','\\|').replace('\n',' ')
        lines.append(f'| [{f["file"]}](logs/{Path(f["file"]).stem}.console) | {f["status"]} | {detail} |')
    baseline=ROOT/'tests/baseline-before-fixes/results.json'
    if baseline.exists():
        old=json.loads(baseline.read_text(encoding='utf-8'))
        before=[f for f in old['files'] if f['status'] in {'FAIL','INCOMPLETE'}]
        after={f['file']:f for f in file_results}
        audit=[]
        with (OUT/'regression-audit.csv').open('w',encoding='utf-8-sig',newline='') as handle:
            writer=csv.writer(handle);writer.writerow(['file','before','after','remaining_cases'])
            for f in before:
                current=after.get(f['file'],{'status':'NOT_RUN'})
                remaining=[c for c in cases if c['file']==f['file'] and c['status'] not in {'PASS','SKIP'}]
                audit.append(dict(file=f['file'],before=f['status'],after=current['status'],remaining=remaining))
                writer.writerow([f['file'],f['status'],current['status'],'; '.join(c['test']+': '+'; '.join(c['reasons']) for c in remaining)])
        (OUT/'regression-audit.json').write_text(json.dumps(audit,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
        lines+=['','## 以前の161失敗・1未完了との照合','',
            f'修正前の対象{len(before)}ファイルを regression-audit.csv / regression-audit.json で個別照合した。現在の判定: '+', '.join(f'{k}={v}' for k,v in Counter(x['after'] for x in audit).items())+'。']
    lines+=['','## 証拠と再実行','',
        '- make test: 上流全件を再実行し、未解決が残れば非ゼロ終了。make check: 移植確認18項目。',
        '- results.json / cases.csv: 全ファイル・全関数の判定と理由。attempts.json: 各起動の終了コードと開始・終了・assert 記録。manifest.json: 対象・除外・上流版・バイナリハッシュ。',
        '- logs/*.console / *.messages / *.test.log / *.events.json: 実測ログ。旧形式の生出力は *.actual。runtest.patch / platform-tests.patch / xxd-x68k.patch: テスト環境の差分。',
        '- run68x は実コンソール・実機速度・ハードウェアを保証しない。XM6 の日本語入力確認は ../japanese/README.md。','']
    (OUT / 'README.md').write_text('\n'.join(lines),encoding='utf-8')
    summary={k:result[k] for k in ['attempted_files','planned_files','file_counts','case_counts']}
    print(json.dumps(summary,ensure_ascii=False,indent=2))
    return any(f['status'] not in {'PASS','SKIP'} for f in file_results)

if __name__=='__main__':
    sys.exit(1 if summarize() else 0)
