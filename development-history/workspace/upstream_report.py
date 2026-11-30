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
    if any(x in reason for x in ['gui', 'x11', 'wayland', 'two clipboards', 'clipboard']):
        return 'GUI・OS クリップボード（要求範囲外／Human68k 標準 API なし）'
    if any(x in reason for x in ['terminal', 'screendump', 'channel', 'job feature', 'job_start', 'clientserver', 'netbeans', 'socket']):
        return 'PTY・非同期 job/channel 等（現行 Human68k/Newlib 構成に API なし）'
    if any(x in reason for x in ['only works on', 'only works in', 'requires unix', 'only supports unix']):
        return '別 OS 固有のテスト（Human68k は Unix/Windows/macOS ではない）'
    if any(x in reason for x in ['program', 'executable', 'python command', 'python not', 'shell command', 'command not available']):
        return '外部プログラム要件（未導入／実行検出・シェル連携の制限）'
    if any(x in reason for x in ['timers', 'reltime', 'startuptime', 'profile']):
        return 'タイマ・計時・プロファイル（現行移植で未実装／無効）'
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
            rec['passed'] = rec['exit_code'] == 0 and actual is not None and actual.replace(b'\r\n',b'\n') == expected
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
    lines=[
        '# Vim 上流テストスイート実行結果', '',
        '確認日: 2026-11-30（日本時間）。上流テストは **全件成功ではありません**。失敗・異常終了・タイムアウトを対象外に読み替えていません。', '',
        '## 対象と実行環境', '',
        f'- 上流 Vim {manifest["upstream"]["version"]}、コミット `{manifest["upstream"]["commit"]}`。取得済みの固定コミットを検証しました。',
        f'- 実行した vim.x の SHA256: `{manifest["vim_x_sha256"]}`。製品バイナリは変更していません。',
        '- 実際の X68000 用 MC68000/Newlib バイナリを、プロジェクト専用 run68x（メイン RAM 12 MB）で実行。Windows ホスト版 Vim で代用していません。',
        '- スイートは -S runtest.vim を使う通常モードで起動。標準入力は無入力（EOF）、標準出力・エラーはログに保存します。実コンソールのキー入力や端末応答に依存する項目について、XM6／実機と同一条件ではありません。途中停止は未解決として記録しています。',
        f'- src/testdir/Make_all.mak の NEW_TESTS / TEST_VIM9 の個別テストと SCRIPTS_TINY、計 {len(manifest["names"])} ファイルを対象にしました。test_alot / test_alot_latin / test_alot_utf8 は構成する個別ファイルを1回ずつ実行し、重複を避けました。',
        '- 手動専用の test_largefile は下記の理由で実行対象外。ベンチマーク、codestyle、runtime の独立した syntax/indent テストは通常の src/testdir スイートとは別対象です。',
        '- 上流の runtest.vim、各 Test_ 関数、assert、CheckFeature 等を利用。各テスト本体・期待値・上流スキップ条件は書き換えていません。原本 sources/vim は変更せず、短いパス projects/vim/t にコピーして実行しました。',
        '- 実行時 runtime は上流コピーに、この移植で配布している軽量 filetype.vim を適用したものです。encoding は上流 runtest.vim が UTF-8 に変更します。これはコンソールでの UTF-8 日本語表示の保証ではありません。', '',
        '## 集計', '',
        'ファイル単位:', '', '| 判定 | 数 |', '|---|---:|',
    ]
    for status,count in result['file_counts'].items():
        lines.append(f'| {status} | {count} |')
    lines += ['', '関数単位（旧形式は1ファイルを1ケースとする。読み込み段階でスキップされたファイル内の関数数は加算しない）:', '', '| 判定 | 数 |','|---|---:|']
    for status,count in result['case_counts'].items():
        lines.append(f'| {status} | {count} |')
    lines += ['', '- PASS: 上流 assert にエラーなし。SKIP: 上流のチェックが理由を付けて停止。FAIL: assert 不一致・例外。',
              '- ABORT: 関数の完了記録がない（途中終了／中断）。TIMEOUT: ホストの無進捗監視で停止。NOT_RUN: 関数を発見したが到達できなかったもの。これらは未解決として扱います。',
              '- ファイルの FAIL には関数の失敗のほか、スクリプト読み込み段階のエラーを含みます。関数が通っただけでファイル全体を成功にはしません。', '',
              '- 上流起動器は失敗があっても qall! で終了するため、プロセスの終了コード0だけで成功にせず、各 assert とソース読み込み・完了記録から判定します。', '',
              '- 初回の make test で Vim 自体の終了後に未到達の名前付き関数が残った4ファイルは、既に呼んだ関数を除外して4起動の追加実行を行いました。make-attempts.json が本実行、completion-attempts.json が追加分、attempts.json が統合集計の原本です。起動器も修正し、次回の make test ではこの続行を自動で行います。終了・停止した関数の失敗を成功に置き換える処理はありません。', '',
              '## 実行できないものと理由', '',
              '| 分類 | スキップ記録数（関数＋読み込み段階） |', '|---|---:|']
    for category,count in categories.most_common():
        lines.append(f'| {category} | {count} |')
    lines += ['', 'Human68k 標準環境に POSIX の fork/execve、PTY、非同期パイプ、Unix ジョブ制御、X11/Wayland はありません。この Newlib 構成では job/channel/:terminal/clientserver に依存するテストや、その仕組みを使う画面ダンプテストを実行できません。GUI は元の要求に従い含めていません。Unix/Windows 固有のテストは Human68k の仕様確認には使えません。', '',
              '一方、timers/reltime、vartabs、組み込み Python/Ruby/Lua 等の無効機能や、外部ツールがないことは「X68000 では永久に実装不可能」という判断ではありません。現行ビルド／テスト環境の制限として分けています。外部ツールはホスト上に存在するだけでは、ゲストから利用できることにはなりません。', '',
              '**機能判定の不整合も確認しました。** 共通コード用の UNIX マクロのため実測 has("unix")=1 となりますが、Human68k が POSIX OS になったわけではありません。また has("reltime")=0 でも exists("*reltimefloat")=1 です。このため上流の CheckUnix や CheckFunction だけでは止まらず、Unix 専用の入力・マウス・シグナル試験や正規表現の時間制限試験が実行される場合があります。これらの実測 FAIL / TIMEOUT も保持し、後から SKIP に書き換えていません。機能広告と実装の整合は別途修正が必要です。実測値は capabilities.json、機能一覧は version.txt に保存しました。', '',
              '- test_largefile.vim / Test_largefile(): 4,000,000,000 バイトのファイルを作成します。現行 Newlib 構成の off_t は符号付き32 bitであり対象外です。上流の通常 make test からも除外され、手動実行専用です。',
              '- タイムアウトや実行時クラッシュは、原因を確定していないため「OS の仕様上不可能」というスキップにしていません。12 MB のメモリ量、スタック、移植コード、run68x の DOS 実装等の切り分けが必要です。', '',
              '全スキップの原文と対象ファイル・関数は [cases.csv](cases.csv) および [results.json](results.json) に保存しています。', '',
              'test_expand_dllpath.vim は例外で、上流が SKIPPED を投げず、有効な *dll オプションがある場合だけ関数を動的に定義します。このビルドでは対象オプションがすべて無効で関数が生成されないことを上流ソースの s:generate_test_if_exists() と照合し、SOURCE CONDITION と明記して構成による SKIP に分類しました。', '',
              '## テスト起動器と補助ツール', '',
              '- opt_test.vim は上流 util/gen_opt_test.vim を X68000 用 Vim で実行して生成します。入力の optiondefs.h と options.txt をバッファに用意する起動スクリプトを使用。生成時の結果は manifest.json の option_generation と logs/option-generator.* に記録します。',
              '- tests/upstream_tests.py が環境を作り、上流 runtest.vim を起動。runtest.patch は未実装 shellslash のオプション判定と、関数開始・終了・読み込みエラーの記録のみです。失敗を許可する TEST_MAY_FAIL は空、上流の flaky 再実行は無効にしました。',
              f'- {manifest["jobs"]} 個の独立した作業ディレクトリを使用。各プロセスで {manifest["timeout"]} 秒以上、関数開始／終了記録が進まなければ停止します。停止後は新しい Vim で、その関数と既に実行した関数を除いた残りを実行します。途中の失敗記録は保持し、成功へ置き換えません。',
              '- 旧形式の .in テストは共通 setup.vim と UTF-8 の初期化後、公式 dotest.in を入力。比較時だけ CRLF を LF に正規化します。上流 Make_mvc.mak も出力を ff=unix に変換して .ok と比較します。変換前の実測出力とハッシュも保存しています。',
              '- 既存の Human68k COMMAND.X をゲスト側のシェルとして配置し、shelltemp を指定。Unix sh の構文・プロセス機構までエミュレートするものではありません。子 Vim が起動できず出力ファイルがないケースは FAIL のまま記録しています。',
              '- 上流 xxd.c も MC68000/Newlib 用 xxd.x にビルドし、テスト領域に配置しました。Newlib のテキスト変換を避けるバイナリ入出力の差分は xxd-x68k.patch に保存しています。上流の executable() 判定で利用不可となる場合は、そのスキップを保持します。配置しただけではテスト成功と判定しません。', '',
              'xxd.x 自体は起動でき、NUL・CRLF・Ctrl-Z・0x80・0xFF を含むバイナリの往復変換にも成功しました（toolcheck/results.json）。一方、run68x で DOS_FILES の拡張子欄を測定すると 00,00,00、Newlib stat の実行権限ビットは0でした（stat-probe.txt、診断ソース ../upstream_stat_probe.c）。Newlib stat.c はこの拡張子欄で .x/.z の実行権限を判断しますが、run68x の Files() は packed name を埋める一方、この予約領域の拡張子欄を埋めていません。この組合せが executable()=0 と上流 xxd テストのスキップにつながっています。X68000 で xxd が実行不可能という意味ではなく、テスト用エミュレータと libc の互換性に未解決点があります。', '',
              '## ファイル別の結果', '',
              '| ファイル | 判定 | 関数内訳・理由 |', '|---|---|---|']
    for f in file_results:
        detail=', '.join(f'{k}={v}' for k,v in f.get('counts',{}).items())
        if f.get('source_errors'):
            detail+='; SOURCE_ERROR='+str(len(f['source_errors']))
        if f.get('process_issues'):
            detail+='; PROCESS_ABORT='+str(len(f['process_issues']))
        if f.get('source_skips'):
            detail+='; '+'; '.join(f['source_skips'])
        if f.get('reason'):
            detail+='; '+f['reason']
        detail=detail.replace('|','\\|').replace('\n',' ')
        lines.append(f'| [{f["file"]}](logs/{Path(f["file"]).stem}.console) | {f["status"]} | {detail} |')
    lines += ['', '## 失敗・未解決事項', '',
              '実行できるはずの編集コアや Vim9 にも失敗があるため、上流全体と互換とは判断できません。次は実測された例です。原因を確定していないものを OS 仕様差に分類していません。', '',
              '| テスト | 実測エラー（抜粋） |', '|---|---|']
    if manifest.get('option_generation') and not manifest['option_generation']['generated']:
        error=str(manifest['option_generation']).replace('|','\\|').replace('\n',' ')[:700]
        lines.append(f'| test_options_all.vim の準備 | {error}。生成されず実行できなかったため INCOMPLETE。OS 仕様による除外ではありません。 |')
    for filename in ['test_assert.vim','test_number.vim','test_bufline.vim','test_filetype.vim','test_vim9_expr.vim','test_vim9_class.vim']:
        example=next((c for c in cases if c['file']==filename and c['status'] in {'FAIL','ABORT','TIMEOUT'}),None)
        if example:
            error='; '.join(example['reasons'])
            error=re.sub(r'command line\.\.script .*?runtest\.vim\[\d+\]\.\.function RunTheTest\[\d+\]\.\.', '', error)
            error=error[:500].replace('|','\\|').replace('\n',' ')
            lines.append(f'| {filename} / {example["test"]} | {error} |')
    lines += ['', 'これらの解決には、子プロセス起動・パス／ファイル操作・画面寸法・Vim9 実行時・メモリ制限・エミュレータ実装の個別の切り分けが必要です。今回の依頼ではテスト実行と結果記録を行い、失敗を隠す期待値変更や製品コードの修正は行っていません。', '',
              '## 証拠データと再実行', '',
              '- results.json: ファイル／関数ごとの判定、失敗・スキップの原文。cases.csv: 表計算等で絞り込める一覧。',
              '- attempts.json: 各起動の終了コードと全イベント。logs/*.console: 実測コンソール。logs/*.messages / *.test.log: 上流の記録。logs/*.events.json: 各関数の assert 結果。旧形式の実測出力は logs/*.actual。',
              '- manifest.json: 全対象、除外、版、バイナリハッシュ。runtest.patch / xxd-x68k.patch: テスト環境側の差分。',
              '- make test: 上流テストを再実行し、失敗が残っていれば非ゼロで終了。make check: 従来の移植確認15項目。両者は別の検証です。',
              '- run68x ではハードウェア・実機時間・実機コンソールを保証しません。XM6 上の日本語入力確認は ../japanese/README.md を参照してください。', '']
    (OUT / 'README.md').write_text('\n'.join(lines),encoding='utf-8')
    summary={k:result[k] for k in ['attempted_files','planned_files','file_counts','case_counts']}
    print(json.dumps(summary,ensure_ascii=False,indent=2))
    return any(f['status'] not in {'PASS','SKIP'} for f in file_results)

if __name__=='__main__':
    sys.exit(1 if summarize() else 0)
