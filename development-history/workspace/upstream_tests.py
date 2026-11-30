#!/usr/bin/env python3
"""Run the pinned upstream Vim tests with the actual Human68k Vim binary."""
from pathlib import Path
import argparse
import difflib
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor, as_completed

ROOT = Path(__file__).resolve().parents[1]
UPSTREAM = (ROOT / '../../sources/vim').resolve()
OUT = ROOT / 'tests/upstream-suite'
# Keep the guest path short: Human68k/Newlib has a small full-path budget.
WORK = ROOT / 't'
TD = WORK / 'src/testdir'

def winpath(path):
    return subprocess.check_output(['cygpath', '-m', str(path)], text=True).strip()

def prepare():
    TD.mkdir(parents=True, exist_ok=True)
    shutil.copytree(UPSTREAM / 'src/testdir', TD, dirs_exist_ok=True)
    shutil.copytree(UPSTREAM / 'runtime', WORK / 'runtime', dirs_exist_ok=True)
    for header in (UPSTREAM / 'src').glob('*.h'):
        shutil.copy2(header, WORK / 'src' / header.name)
    shutil.copy2(ROOT / 'vim.x', WORK / 'src/vim.x')
    shutil.copy2(ROOT / 'runtime/filetype.vim', WORK / 'runtime/filetype.vim')
    (OUT / 'logs').mkdir(exist_ok=True)
    print('Prepared isolated upstream tests and runtime', flush=True)

def write_init(td, skip=()):
    init = '\n'.join([
        'set nocompatible nomore',
        "let $VIMRUNTIME='" + winpath(WORK / 'runtime') + "'",
        "let $VIM='" + winpath(WORK) + "'",
        "let $HOME='" + winpath(td / 'XfakeHOME') + "'",
        "let $TEST_NO_RETRY='yes'",
        "let $TEST_MAY_FAIL=''",
        "let $TEST_FILTER=''",
        "let $TEST_SKIP_PAT='" + ('^\\%(' + '\\|'.join(skip) + '\\)()$' if skip else '') + "'",
        "let g:x68_events='" + winpath(td / 'events.jsonl') + "'",
        "let &shell='" + winpath(WORK / 'src/command.x') + "'",
        'set shellcmdflag=/c shelltemp',
        "let $XXD='" + winpath(WORK / 'src/xxd.x') + "'",
        'set runtimepath=$VIMRUNTIME',
        'set packpath=$VIMRUNTIME',
        'au SwapExists * let v:swapchoice="e"',
        '',
    ])
    (td / 'portinit.vim').write_text(init, encoding='ascii')
    (td / 'vimcmd').write_text('../vim.x\n', encoding='ascii')

def prepare_helpers():
    shutil.copy2(ROOT / '../../shared/COMMAND.X', WORK / 'src/command.x')
    original = (UPSTREAM / 'src/xxd/xxd.c').read_text()
    human = '''#if defined(X68K)
# include <fcntl.h>
struct x68_fdent { char *name; unsigned int flags; };
extern struct x68_fdent __fd_list[];
static FILE *x68_binary(FILE *fp) {
  __fd_list[fileno(fp)].flags |= O_BINARY;
  return fp;
}
# define BIN_READ(dummy) "rb"
# define BIN_WRITE(dummy) "wb"
# define BIN_CREAT(dummy) (O_CREAT|O_BINARY)
# define BIN_ASSIGN(fp, dummy) x68_binary(fp)
# define PATH_SEP '/'
#elif defined(WIN32)
# define BIN_READ'''
    patched = original.replace('#if defined(WIN32)\n# define BIN_READ', human, 1)
    (WORK / 'src/xxd_x68k.c').write_text(patched)
    (OUT / 'xxd-x68k.patch').write_text(''.join(difflib.unified_diff(original.splitlines(True), patched.splitlines(True), fromfile='upstream/xxd.c', tofile='x68k/xxd.c')))
    subprocess.run(['m68k-xelf-gcc', '-DX68K', '-m68000', '-O2', '-g', '-Wall', '-Wextra', str(WORK / 'src/xxd_x68k.c'), '-o', str(WORK / 'src/xxd.x')], check=True)

def generate_options():
    """Build the generated test input with the target Vim, never a host Vim."""
    write_init(TD)
    for filename in ['opt_test.vim','gen_opt_test.log']:
        (TD/filename).unlink(missing_ok=True)
    (TD/'portgen.vim').write_text('set encoding=utf-8\nedit ../optiondefs.h\nbadd ../../runtime/doc/options.txt\nsource util/gen_opt_test.vim\n')
    command=[str(ROOT/'tools/run68.exe'),str(ROOT/'vim.x'),'-N','-u','portinit.vim','-i','NONE','-es','-S','portgen.vim']
    try:
        proc=subprocess.run(command,cwd=TD,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=45)
        code,console=proc.returncode,proc.stdout
    except subprocess.TimeoutExpired as exc:
        code,console='timeout',exc.stdout or b''
    (OUT/'logs/option-generator.console').write_bytes(console)
    info=dict(exit_code=code,generated=(TD/'opt_test.vim').exists())
    if (TD/'gen_opt_test.log').exists():
        shutil.copy2(TD/'gen_opt_test.log',OUT/'logs/option-generator.log')
        info['errors']=(TD/'gen_opt_test.log').read_text(errors='replace')
    print('Upstream option-test generation:',info,flush=True)
    return info

def capture_capabilities():
    script="""call writefile([json_encode({'unix':has('unix'),'reltime':has('reltime'),'reltimefloat_function':exists('*reltimefloat'),'timers':has('timers'),'job':has('job'),'channel':has('channel'),'terminal':has('terminal'),'gui':has('gui'),'xxd_executable':executable('src/xxd.x')})], 'CAPS.TXT')
qa!
"""
    (WORK/'CAPS.EX').write_text(script)
    run=[str(ROOT/'tools/run68.exe'),str(ROOT/'vim.x')]
    subprocess.run(run+['-N','-u','NONE','-i','NONE','-n','-es','-S','CAPS.EX'],cwd=WORK,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20,check=True)
    caps=json.loads((WORK/'CAPS.TXT').read_text())
    (OUT/'capabilities.json').write_text(json.dumps(caps,indent=2)+'\n')
    version=subprocess.run(run+['--version'],cwd=WORK,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20,check=True)
    (OUT/'version.txt').write_bytes(version.stdout)

def patch_runner(td):
    original = (UPSTREAM / 'src/testdir/runtest.vim').read_text()
    modified = original.replace('set shellslash\n', "if exists('+shellslash')\n  set shellslash\nendif\n", 1)
    modified = modified.replace("func RunTheTest(test)\n", "func RunTheTest(test)\n  call writefile([json_encode({'event': 'begin', 'test': a:test})], g:x68_events, 'a')\n", 1)
    modified = modified.replace("endfunc\n\nfunction Delete_Xtest_Files()", "  call writefile([json_encode({'event': 'end', 'test': a:test, 'errors': copy(v:errors), 'skipped': skipped, 'reason': skipped ? get(s:skipped, -1, '') : ''})], g:x68_events, 'a')\nendfunc\n\nfunction Delete_Xtest_Files()", 1)
    modified = modified.replace('func FinishTesting()\n', "func FinishTesting()\n  call writefile([json_encode({'event': 'finish', 'done': s:done, 'fail': s:fail, 'errors': copy(s:errors), 'pending_errors': copy(v:errors), 'skipped': copy(s:skipped)})], g:x68_events, 'a')\n", 1)
    modified = modified.replace('" If there is an extra argument filter the function names against it.', "call writefile([json_encode({'event': 'discovered', 'tests': s:tests, 'source_errors': copy(s:errors), 'source_skipped': copy(s:skipped)})], g:x68_events, 'a')\n\n\" If there is an extra argument filter the function names against it.", 1)
    (td / 'runtest.vim').write_text(modified)
    (OUT / 'runtest.patch').write_text(''.join(difflib.unified_diff(original.splitlines(True), modified.splitlines(True), fromfile='upstream/runtest.vim', tofile='x68k/runtest.vim')))

def events(td):
    result = []
    if (td / 'events.jsonl').exists():
        for line in (td / 'events.jsonl').read_text(encoding='utf-8', errors='replace').splitlines():
            try:
                result.append(json.loads(line))
            except json.JSONDecodeError:
                pass
    return result

def invoke(name, timeout=20, attempt=1, skip=(), td=TD):
    write_init(td, skip)
    for file in ['messages', 'test.log', name + '.res']:
        (td / file).unlink(missing_ok=True)
    (td / 'events.jsonl').unlink(missing_ok=True)
    command = [str(ROOT / 'tools/run68.exe'), str(ROOT / 'vim.x'),
               '-f', '-N', '-u', 'portinit.vim', '-U', 'NONE', '-i', 'NONE',
               '--noplugin', '--not-a-term', '-S', 'runtest.vim', name + '.vim']
    start = time.monotonic()
    stem = name + ('.retry' + str(attempt) if attempt > 1 else '')
    with (OUT / 'logs' / (stem + '.console')).open('wb') as console:
        proc = subprocess.Popen(command, cwd=td, stdin=subprocess.DEVNULL, stdout=console, stderr=subprocess.STDOUT)
        activity = start
        event_size = 0
        code = None
        while proc.poll() is None:
            size = (td / 'events.jsonl').stat().st_size if (td / 'events.jsonl').exists() else 0
            if size != event_size:
                activity, event_size = time.monotonic(), size
            if time.monotonic() - activity > timeout:
                proc.kill()
                proc.wait()
                code = 'timeout'
                break
            time.sleep(0.1)
        if code is None:
            code = proc.returncode
    ev = events(td)
    (OUT / 'logs' / (stem + '.events.json')).write_text(json.dumps(ev, ensure_ascii=False, indent=2), encoding='utf-8')
    record = dict(file=name + '.vim', attempt=attempt, exit_code=code, elapsed=round(time.monotonic()-start, 3), events=ev,
                  res=(td / (name + '.res')).exists())
    for file in ['messages', 'test.log']:
        if (td / file).exists():
            data = (td / file).read_bytes()
            (OUT / 'logs' / (stem + '.' + file)).write_bytes(data)
            record[file] = data.decode('utf-8', errors='replace')
    print(f'{stem}: exit={code} completed={sum(e["event"] == "end" for e in ev)} {record["elapsed"]}s', flush=True)
    return record

def old_test(name, td, timeout):
    write_init(td)
    with (td / 'portinit.vim').open('a') as init:
        init.write('source util/setup.vim\nset encoding=utf-8\n')
    (td / 'test.out').unlink(missing_ok=True)
    (OUT / 'logs' / (name + '.actual')).unlink(missing_ok=True)
    shutil.copy2(td / (name + '.ok'), td / 'test.ok')
    command = [str(ROOT / 'tools/run68.exe'), str(ROOT / 'vim.x'), '-f', '-u', 'portinit.vim', '-U', 'NONE',
               '-i', 'NONE', '--noplugin', '--not-a-term', '-s', 'dotest.in', name + '.in']
    start = time.monotonic()
    try:
        proc = subprocess.run(command, cwd=td, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=timeout)
        code, console = proc.returncode, proc.stdout
    except subprocess.TimeoutExpired as exc:
        code, console = 'timeout', exc.stdout or b''
    (OUT / 'logs' / (name + '.console')).write_bytes(console)
    actual = (td / 'test.out').read_bytes() if (td / 'test.out').exists() else None
    expected = (td / (name + '.ok')).read_bytes()
    if actual is not None:
        (OUT / 'logs' / (name + '.actual')).write_bytes(actual)
    record = dict(file=name + '.in', old_style=True, exit_code=code, elapsed=round(time.monotonic()-start,3), passed_raw_bytes=code==0 and actual==expected,
                  passed=code==0 and actual is not None and actual.replace(b'\r\n',b'\n')==expected,
                  expected_sha256=hashlib.sha256(expected).hexdigest(), actual_sha256=hashlib.sha256(actual).hexdigest() if actual is not None else None)
    print(f'{name}: old-style exit={code} pass={record["passed"]}', flush=True)
    return record

def worker(number, names, timeout, copy=False):
    td = WORK / 'src' / ('testdir' + str(number)) if copy else TD
    if copy:
        shutil.copytree(UPSTREAM / 'src/testdir', td, dirs_exist_ok=True)
        if (TD/'opt_test.vim').exists():
            shutil.copy2(TD/'opt_test.vim',td/'opt_test.vim')
    patch_runner(td)
    records = []
    for name in names:
        if re.fullmatch(r'test\d+', name):
            records.append(old_test(name, td, timeout))
        else:
            skip = set()
            known = set()
            attempt = 0
            while True:
                attempt += 1
                rec = invoke(name, timeout, attempt, skip, td)
                records.append(rec)
                (OUT / f'attempts-{number}.json').write_text(json.dumps(records, ensure_ascii=False, indent=2), encoding='utf-8')
                ev = rec['events']
                begun = [e['test'].removesuffix('()') for e in ev if e['event'] == 'begin']
                known.update(t.removesuffix('()') for e in ev if e['event']=='discovered' for t in e['tests'] if t)
                if not known - skip - set(begun):
                    break
                if not set(begun) - skip:
                    break
                skip.update(begun)
        (OUT / f'attempts-{number}.json').write_text(json.dumps(records, ensure_ascii=False, indent=2), encoding='utf-8')
    return records

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--prepare', action='store_true')
    parser.add_argument('--timeout', type=int, default=20)
    parser.add_argument('--all', action='store_true')
    parser.add_argument('--jobs', type=int, default=1)
    parser.add_argument('names', nargs='*')
    args = parser.parse_args()
    (OUT/'logs').mkdir(parents=True,exist_ok=True)
    if args.prepare:
        prepare()
    elif not (WORK / 'runtime/doc/help.txt').exists() or not (TD / 'runtest.vim').exists():
        prepare()
    prepare_helpers()
    capture_capabilities()
    names = args.names
    if args.all:
        option_generation=generate_options()
        # NEW_TESTS lists individual files plus aggregate files; execute each
        # individual file exactly once, including files grouped by test_alot.
        makeall = (UPSTREAM / 'src/testdir/Make_all.mak').read_text()
        block = makeall.split('NEW_TESTS =', 1)[1].split('# Test targets', 1)[0]
        vim9 = makeall.split('TEST_VIM9 =', 1)[1].split('TEST_VIM9_RES', 1)[0]
        names = sorted(set(re.findall(r'\btest_\w+', block + vim9)) - {'test_alot', 'test_alot_latin', 'test_alot_utf8', 'test_largefile'})
        tiny = makeall.split('SCRIPTS_TINY =', 1)[1].split('SCRIPTS_TINY_OUT', 1)[0]
        names = re.findall(r'\btest\d+', tiny) + names
        (OUT / 'manifest.json').write_text(json.dumps(dict(names=names, excluded={'test_largefile.vim': 'Manually invoked upstream test creates 4,000,000,000 byte file: exceeds signed 32-bit off_t; not part of upstream default make test either.'}, aggregates=['test_alot','test_alot_latin','test_alot_utf8'], option_generation=option_generation, jobs=args.jobs, timeout=args.timeout, upstream=json.loads((ROOT/'UPSTREAM.json').read_text()), vim_x_sha256=hashlib.sha256((ROOT/'vim.x').read_bytes()).hexdigest()), ensure_ascii=False, indent=2), encoding='utf-8')
    records = []
    if args.jobs == 1:
        records = worker(0, names, args.timeout)
    else:
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            futures = [pool.submit(worker, n, names[n::args.jobs], args.timeout, True) for n in range(args.jobs)]
            for future in as_completed(futures):
                records.extend(future.result())
    (OUT / 'attempts.json').write_text(json.dumps(records, ensure_ascii=False, indent=2), encoding='utf-8')
    print('Recorded', len(records), 'attempts for', len(names), 'test files', flush=True)
    if args.all:
        from upstream_report import summarize
        sys.exit(1 if summarize(records) else 0)
    failed = any(r.get('old_style') and not r['passed'] or any(e['event']=='end' and e['errors'] or e['event']=='discovered' and e['source_errors'] or e['event']=='finish' and (e['fail'] or e['pending_errors']) for e in r.get('events',[])) or r['exit_code'] not in (0,) or not r.get('old_style') and not any(e['event']=='finish' for e in r.get('events',[])) for r in records)
    sys.exit(1 if failed else 0)
