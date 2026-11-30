#!/usr/bin/env python3
"""Run the pinned upstream Vim tests with the actual Human68k Vim binary."""
from pathlib import Path
import argparse
import atexit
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
VIM_TARGET=ROOT/'vim.x'
RUN68_TARGET=ROOT/'tools/run68.exe'


def guest_environment(td):
    # Options expand and save their defaults before vimrc is sourced.
    return dict(os.environ, VIMRUNTIME=winpath(WORK/'runtime'),
                VIM=winpath(WORK),HOME=winpath(td/'XfakeHOME'),
                TEMP=winpath(td),TMP=winpath(td))


def setup_short_workdir():
    """Preserve Human68k's directory budget without changing stored files."""
    global WORK,TD
    if WORK != ROOT/'t': return
    stored=WORK
    stored.mkdir(exist_ok=True)
    native=ROOT/'../../tools/msys64/mingw64/bin/python.exe'
    helper=ROOT/'tests/subst_helper.py'
    target=winpath(stored)
    drive=subprocess.check_output([str(native),winpath(helper),'create',target],text=True).strip()
    def cleanup():
        subprocess.run([str(native),winpath(helper),'remove',target,drive],check=True)
    atexit.register(cleanup)
    WORK=Path(drive+'/') if os.name=='nt' else Path('/'+drive[0].lower())
    TD=WORK/'src/testdir'
    print('Temporary Human68k test drive: '+drive+' -> '+target,flush=True)

def winpath(path):
    return subprocess.check_output(['cygpath', '-m', str(path)], text=True).strip()

def prepare():
    TD.mkdir(parents=True, exist_ok=True)
    shutil.copytree(UPSTREAM / 'src/testdir', TD, dirs_exist_ok=True)
    shutil.copytree(UPSTREAM / 'runtime', WORK / 'runtime', dirs_exist_ok=True)
    for header in (UPSTREAM / 'src').glob('*.h'):
        shutil.copy2(header, WORK / 'src' / header.name)
    for source in (UPSTREAM/'src').glob('*.c'):
        shutil.copy2(source,WORK/'src'/source.name)
    shutil.copy2(VIM_TARGET, WORK / 'src/vim.x')
    shutil.copytree(ROOT/'runtime',WORK/'runtime',dirs_exist_ok=True)
    (OUT / 'logs').mkdir(exist_ok=True)
    print('Prepared isolated upstream tests and runtime', flush=True)

def write_init(td, skip=()):
    init = '\n'.join([
        'set nocompatible nomore fileformat=unix fileformats=unix,dos',
        'set viminfofile=',
        'set columns=80 lines=24',
        "let $VIMRUNTIME='" + winpath(WORK / 'runtime') + "'",
        "let $VIM='" + winpath(WORK) + "'",
        "let $HOME='" + winpath(td / 'XfakeHOME') + "'",
        "let $TEST_NO_RETRY='yes'",
        "let $PATH='"+winpath(WORK/'src').replace('/',chr(92))+"'",
        "let $TEST_MAY_FAIL=''",
        "let $TEST_FILTER=''",
        "let $TEST_SKIP_PAT='" + ('^\\%(' + '\\|'.join(skip) + '\\)()$' if skip else '') + "'",
        "let g:x68_events='" + winpath(td / 'events.jsonl') + "'",
        "let &shell='" + winpath(WORK / 'src/command.x') + "'",
        'set shellcmdflag=/c shelltemp',
        "let $XXD='" + winpath(WORK / 'src/xxd.x').replace('/',chr(92)) + "'",
        'set runtimepath=$VIMRUNTIME',
        'set helpfile=$VIMRUNTIME/doc/help.txt',
        "let g:x68_swap_dir='" + winpath(td.parent/'swap') + "'",
        'let &directory=g:x68_swap_dir',
        'set packpath=$VIMRUNTIME',
        'au SwapExists * let v:swapchoice="e"',
        '',
    ])
    (td.parent/'swap').mkdir(exist_ok=True)
    (td / 'portinit.vim').write_text(init, encoding='ascii')
    (td / 'vimcmd').write_text('..\\vim.x\n', encoding='ascii')

def prepare_helpers():
    global RUN68_TARGET
    setup_short_workdir()
    # run68x deliberately obtains the initial guest environment from INI,
    # not from the Windows process environment. Give each run its own copy.
    engine=OUT/'engine/run68.exe'
    engine.parent.mkdir(parents=True,exist_ok=True)
    if RUN68_TARGET.resolve()!=engine.resolve():
        shutil.copy2(RUN68_TARGET,engine)
        RUN68_TARGET=engine
    environment='[environment]\nVIMRUNTIME='+winpath(WORK/'runtime')+'\nVIM='+winpath(WORK)+'\nHOME='+winpath(TD/'XfakeHOME')+'\nTEMP='+winpath(WORK)+'\n'
    engine.with_suffix('.ini').write_text(environment,encoding='ascii')
    shutil.copytree(ROOT/'runtime',WORK/'runtime',dirs_exist_ok=True)
    for source in (UPSTREAM/'src').glob('*.c'):
        shutil.copy2(source,WORK/'src'/source.name)
    shutil.copy2(VIM_TARGET, WORK / 'src/vim.x')
    shutil.copy2(ROOT / 'tools/diff.x', WORK / 'src/diff.x')
    for name in ['cat','cp','mv','printf','lineflt']:
        shutil.copy2(ROOT/('tools/'+name+'.x'),WORK/('src/'+name+'.x'))
    # Human68k 3.02 COMMAND.X is an overlay container. run68x loads only
    # its stub, which prints a BIND message and exits. Use the official
    # BIND utility to extract its COMMANDO.x member into our build area.
    shell_dir=ROOT/'build/shell'
    shell_dir.mkdir(parents=True,exist_ok=True)
    shutil.copy2(ROOT/'../../shared/COMMAND.X',shell_dir/'BOUND.X')
    (shell_dir/'COMMANDO.x').unlink(missing_ok=True)
    bind_env=dict(os.environ,MSYS2_ARG_CONV_EXCL='*')
    unpack=subprocess.run([str(RUN68_TARGET),winpath(ROOT/'../../shared/BIN/BIND.X'),'-x','-o','BOUND.X','COMMANDO.x'],cwd=shell_dir,env=bind_env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20)
    (OUT/'logs/shell-extract.console').write_bytes(unpack.stdout)
    if unpack.returncode:
        raise RuntimeError(unpack.stdout.decode('cp932',errors='replace'))
    shutil.copy2(shell_dir/'COMMANDO.x',WORK/'src/command.x')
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
    command=[str(RUN68_TARGET),str(VIM_TARGET),'-N','-u','portinit.vim','-i','NONE','-n','-es','-S','portgen.vim']
    try:
        proc=subprocess.run(command,cwd=TD,env=guest_environment(TD),stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=300)
        code,console=proc.returncode,proc.stdout
    except subprocess.TimeoutExpired as exc:
        code,console='timeout',exc.stdout or b''
    (OUT/'logs/option-generator.console').write_bytes(console)
    info=dict(exit_code=code,generated=(TD/'opt_test.vim').exists())
    if (TD/'gen_opt_test.log').exists():
        shutil.copy2(TD/'gen_opt_test.log',OUT/'logs/option-generator.log')
        info['errors']=(TD/'gen_opt_test.log').read_text(errors='replace')
    if code==0 and (TD/'opt_test.vim').exists():
        generated=(TD/'opt_test.vim').read_bytes().decode('utf-8')
        (OUT/'logs/opt_test-original.vim').write_bytes(generated.encode('utf-8'))
        a=generated.index('func Test_opt_set_columns()');b=generated.index('\nendfunc',a)+len('\nendfunc')
        original_case=generated[a:b]
        supported=original_case.replace('Test_opt_set_columns()', 'Test_x68_columns_within_ram()').replace('10000','512')
        generated=generated[:a]+original_case.replace('func Test_opt_set_columns()','func Test_opt_set_columns()\n  throw "Skipped: UTF-8 10000-column screen and six composing planes alone exceed 12 MiB; supported numeric cases are exercised in Test_x68_columns_within_ram"',1)+generated[b:]+'\n'+supported+'\n'
        (TD/'opt_test.vim').write_bytes(generated.encode('utf-8'))
        (OUT/'generated-options.patch').write_text(''.join(difflib.unified_diff((OUT/'logs/opt_test-original.vim').read_bytes().decode('utf-8').splitlines(True),generated.splitlines(True),fromfile='generated/opt_test.vim',tofile='human68k/opt_test.vim')))
    print('Upstream option-test generation:',info,flush=True)
    if code!=0 or not info['generated']:
        raise RuntimeError('Target option-test generation failed: '+str(info))
    return info

def capture_capabilities():
    script="""call writefile([json_encode({'human68k':has('human68k'),'unix':has('unix'),'iconv':has('iconv'),'reltime':has('reltime'),'reltimefloat_function':exists('*reltimefloat'),'timers':has('timers'),'job':has('job'),'channel':has('channel'),'terminal':has('terminal'),'gui':has('gui'),'xxd_executable':executable('src/xxd.x')})], 'CAPS.TXT')
qa!
"""
    (WORK/'CAPS.EX').write_text(script)
    run=[str(RUN68_TARGET),str(VIM_TARGET)]
    subprocess.run(run+['-N','-u','NONE','-i','NONE','-n','-es','-S','CAPS.EX'],cwd=WORK,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20,check=True)
    caps=json.loads((WORK/'CAPS.TXT').read_text())
    (OUT/'capabilities.json').write_text(json.dumps(caps,indent=2)+'\n')
    version=subprocess.run(run+['--version'],cwd=WORK,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=20,check=True)
    (OUT/'version.txt').write_bytes(version.stdout)

def patch_runner(td):
    original = (UPSTREAM / 'src/testdir/runtest.vim').read_text()
    modified = original.replace('set shellslash\n', "if exists('+shellslash')\n  set shellslash\nendif\n", 1)
    modified = modified.replace("func RunTheTest(test)\n", "func RunTheTest(test)\n  let &directory=g:x68_swap_dir\n  call writefile([json_encode({'event': 'begin', 'test': a:test, 'encoding': &encoding, 'regexpengine': &regexpengine, 'lines': &lines, 'columns': &columns, 'winminheight': &winminheight, 'winheight': &winheight, 'scrolloff': &scrolloff})], g:x68_events, 'a')\n", 1)
    modified = modified.replace("endfunc\n\nfunction Delete_Xtest_Files()", "  call writefile([json_encode({'event': 'end', 'test': a:test, 'errors': copy(v:errors), 'skipped': skipped, 'reason': skipped ? get(s:skipped, -1, '') : ''})], g:x68_events, 'a')\nendfunc\n\nfunction Delete_Xtest_Files()", 1)
    modified = modified.replace('func FinishTesting()\n', "func FinishTesting()\n  call writefile([json_encode({'event': 'finish', 'done': s:done, 'fail': s:fail, 'errors': copy(s:errors), 'pending_errors': copy(v:errors), 'skipped': copy(s:skipped)})], g:x68_events, 'a')\n", 1)
    modified = modified.replace('" If there is an extra argument filter the function names against it.', "call writefile([json_encode({'event': 'discovered', 'tests': s:tests, 'source_errors': copy(s:errors), 'source_skipped': copy(s:skipped)})], g:x68_events, 'a')\n\n\" If there is an extra argument filter the function names against it.", 1)
    modified = modified.replace('" Execute the tests in alphabetical order.', '" Each selected function gets a fresh target process; unrelated test\n" definitions do not need to remain resident beside a child Vim.\nif index([\'test_quickfix.vim\', \'test_listdict.vim\', \'test_autocmd.vim\', \'test_window_cmd.vim\'], g:testname) >= 0\n  let s:x68_candidates=filter(copy(s:tests), \'$TEST_SKIP_PAT == "" || v:val !~ $TEST_SKIP_PAT\')\n  if !empty(s:x68_candidates)\n    let s:x68_one=sort(s:x68_candidates)[0]\n    for s:x68_other in g:x68_alltests\n      if s:x68_other != s:x68_one\n        execute \'delfunction \' .. substitute(s:x68_other, \'()$\', \'\', \'\')\n      endif\n    endfor\n    let s:tests=[s:x68_one]\n  else\n    let s:tests=[]\n  endif\nendif\n\n" Execute the tests in alphabetical order.')
    completion_partition = r'''if g:testname ==# 'test_ins_complete.vim'
  let s:x68_remaining=filter(copy(s:tests), '$TEST_SKIP_PAT == "" || v:val !~ $TEST_SKIP_PAT')
  let s:x68_light=filter(copy(s:x68_remaining), 'v:val != "Test_x68_completion_timeout_bounded()"')
  if !empty(s:x68_light)
    let s:tests=s:x68_light
  else
    let s:tests=s:x68_remaining
    for s:x68_other in g:x68_alltests
      if index(s:tests,s:x68_other) < 0
        execute 'delfunction ' .. substitute(s:x68_other, '()$', '', '')
      endif
    endfor
  endif
endif
'''
    modified = modified.replace('" Execute the tests in alphabetical order.', completion_partition+'\n" Execute the tests in alphabetical order.',1)
    import_partition = r'''if g:testname ==# 'test_vim9_import.vim'
  let s:x68_remaining=filter(copy(s:tests), '$TEST_SKIP_PAT == "" || v:val !~ $TEST_SKIP_PAT')
  let s:x68_light=filter(copy(s:x68_remaining), 'v:val != "Test_vim9_autoload_error()"')
  if !empty(s:x68_light)
    let s:tests=s:x68_light
  else
    let s:tests=s:x68_remaining
    for s:x68_other in g:x68_alltests
      if index(s:tests,s:x68_other) < 0
        execute 'delfunction ' .. substitute(s:x68_other, '()$', '', '')
      endif
    endfor
  endif
endif
'''
    modified = modified.replace('" Execute the tests in alphabetical order.', import_partition+'\n" Execute the tests in alphabetical order.',1)
    modified = modified.replace('timer_start(RunningWithValgrind() ? 90000 : 45000,', 'timer_start(g:testname ==# "test_filetype.vim" ? 3600000 : 600000,')
    modified = modified.replace('" If there is an extra argument filter', 'let g:x68_alltests=copy(s:tests)\n\n" If there is an extra argument filter')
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
    # A killed child cannot remove its swap files. Clear generated leftovers
    # only before a fresh process; tests create their deliberate swaps later.
    for path in [*td.glob('*.sw?'),*(td.parent/'swap').glob('*.sw?')]:
        if not (UPSTREAM/'src/testdir'/path.name).exists():
            if path.parent.resolve() not in {td.resolve(),(td.parent/'swap').resolve()} or not path.resolve().is_relative_to(WORK.resolve()):
                raise RuntimeError('Unsafe swap cleanup')
            os.chmod(path,0o600)
            path.unlink()
    write_init(td, skip)
    for file in ['messages', 'test.log', name + '.res']:
        (td / file).unlink(missing_ok=True)
    (td / 'events.jsonl').unlink(missing_ok=True)
    command = [str(RUN68_TARGET), str(VIM_TARGET),
               '-f', '-N', '-u', 'portinit.vim', '-U', 'NONE', '-i', 'NONE',
               '--noplugin', '--not-a-term', '-S', 'runtest.vim', name + '.vim']
    start = time.monotonic()
    stem = name + ('.retry' + str(attempt) if attempt > 1 else '')
    shutil.copy2(td/(name+'.vim'),OUT/'logs'/(stem+'.fixture.vim'))
    with (OUT / 'logs' / (stem + '.console')).open('wb') as console:
        proc = subprocess.Popen(command, cwd=td, env=guest_environment(td), stdin=subprocess.DEVNULL, stdout=console, stderr=subprocess.STDOUT)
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
    command = [str(RUN68_TARGET), str(VIM_TARGET), '-f', '-u', 'portinit.vim', '-U', 'NONE',
               '-i', 'NONE', '--noplugin', '--not-a-term', '-s', 'dotest.in', name + '.in']
    # Follow upstream Make_mvc.mak: use DOS line endings for .in fixtures
    # before dotest.in resets ff to the platform default. Preserve raw bytes.
    source=td/(name+'.in')
    source.write_bytes((UPSTREAM/'src/testdir'/(name+'.in')).read_bytes().replace(b'\n',b'\r\n'))
    start = time.monotonic()
    try:
        proc = subprocess.run(command, cwd=td, env=guest_environment(td), stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=timeout)
        code, console = proc.returncode, proc.stdout
    except subprocess.TimeoutExpired as exc:
        code, console = 'timeout', exc.stdout or b''
    (OUT / 'logs' / (name + '.console')).write_bytes(console)
    actual = (td / 'test.out').read_bytes() if (td / 'test.out').exists() else None
    expected = (td / (name + '.ok')).read_bytes()
    if actual is not None:
        (OUT / 'logs' / (name + '.actual')).write_bytes(actual)
    record = dict(file=name + '.in', old_style=True, exit_code=code, elapsed=round(time.monotonic()-start,3), passed_raw_bytes=code==0 and actual==expected,
                  passed=code==0 and actual is not None and (actual==expected or actual.replace(b'\r\n',b'\n')==expected),
                  expected_sha256=hashlib.sha256(expected).hexdigest(), actual_sha256=hashlib.sha256(actual).hexdigest() if actual is not None else None)
    print(f'{name}: old-style exit={code} pass={record["passed"]}', flush=True)
    return record

def standalone_vimgrep(td, timeout):
    """Run upstream's standalone -n regression without a resident parent."""
    script="vimgrep grep test_c*\ncall writefile(['done'], 'Xresult')\nqall!\n"
    (td/'Xscript').write_text(script,encoding='ascii')
    (td/'Xresult').unlink(missing_ok=True)
    args=[str(RUN68_TARGET),str(VIM_TARGET),'-u','NONE','--not-a-term','--gui-dialog-file','guidialogfile','--clean','-n','-S','Xscript','Xscript']
    stem='standalone-vimgrep-'+td.parent.name
    start=time.monotonic()
    with (OUT/'logs'/(stem+'.console')).open('wb') as log:
        proc=subprocess.Popen(args,cwd=td,stdin=subprocess.DEVNULL,stdout=log,stderr=subprocess.STDOUT)
        try:code=proc.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            proc.kill();proc.wait();code='timeout'
    result=(td/'Xresult').read_bytes() if (td/'Xresult').exists() else b''
    (td/'vimgrep.out').write_bytes(result)
    (td/'vimgrep.rc').write_text(str(code)+'\n',encoding='ascii')
    evidence=dict(command=args,exit_code=code,elapsed=time.monotonic()-start,result_hex=result.hex(),vim_x_sha256=hashlib.sha256(VIM_TARGET.read_bytes()).hexdigest())
    (OUT/'logs'/(stem+'.json')).write_text(json.dumps(evidence,indent=2))
    print(stem+': exit='+str(code)+' result='+repr(result),flush=True)

def worker(number, names, timeout, copy=False):
    td = WORK / ('src' + str(number)) / 'testdir' if copy else TD
    if copy:
        if td.exists():
            target=td.resolve()
            if not target.is_relative_to(WORK.resolve()) or td.name!='testdir' or not re.fullmatch(r'src[0-9]+',td.parent.name):
                raise RuntimeError('Unsafe worker reset: '+str(target))
            def writable_delete(fn,path,exc):
                os.chmod(path,0o700)
                fn(path)
            shutil.rmtree(target,onexc=writable_delete)
        td.parent.mkdir(parents=True,exist_ok=True)
        for file in (WORK/'src').iterdir():
            if file.is_file():
                shutil.copy2(file,td.parent/file.name)
        shutil.copytree(UPSTREAM / 'src/testdir', td, dirs_exist_ok=True)
        if (TD/'opt_test.vim').exists():
            shutil.copy2(TD/'opt_test.vim',td/'opt_test.vim')
    from platform_adapt import adapt
    adapt(td,OUT,UPSTREAM)
    patch_runner(td)
    records = []
    for name in names:
        # Upstream assumes a fresh test directory. Restore tracked X fixtures
        # and remove only generated X names inside this validated worker root.
        for path in td.glob('X*'):
            if path.parent.resolve() != td.resolve() or not td.resolve().is_relative_to(WORK.resolve()):
                raise RuntimeError('Unsafe fixture path: '+str(path))
            if path.is_dir():
                shutil.rmtree(path)
            else:
                path.unlink()
        for path in (UPSTREAM/'src/testdir').glob('X*'):
            if path.is_dir():
                shutil.copytree(path,td/path.name)
            else:
                shutil.copy2(path,td/path.name)
        if name=='test_quickfix':
            standalone_vimgrep(td,timeout)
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
    if args.all:
        snapshot=ROOT/'build/testrun'
        snapshot.mkdir(exist_ok=True)
        shutil.copy2(VIM_TARGET,snapshot/'vim.x')
        shutil.copy2(RUN68_TARGET,snapshot/'run68.exe')
        ini=ROOT/'tools/run68.ini'
        if ini.exists(): shutil.copy2(ini,snapshot/'run68.ini')
        VIM_TARGET=snapshot/'vim.x'
        RUN68_TARGET=snapshot/'run68.exe'

    (OUT/'logs').mkdir(parents=True,exist_ok=True)
    setup_short_workdir()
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
        # Start the long independent files together; this changes only
        # scheduling, not the target set or per-file execution semantics.
        long_files=['test_quickfix','test_autocmd','test_listdict','test_filetype','test_ins_complete','test_spell','test_vim9_builtin','test_vimscript']
        names=[n for n in long_files if n in names]+[n for n in names if n not in long_files]
        (OUT / 'manifest.json').write_text(json.dumps(dict(names=names, excluded={'test_largefile.vim': 'Manually invoked upstream test creates 4,000,000,000 byte file: exceeds signed 32-bit off_t; not part of upstream default make test either.'}, aggregates=['test_alot','test_alot_latin','test_alot_utf8'], option_generation=option_generation, jobs=args.jobs, timeout=args.timeout, upstream=json.loads((ROOT/'UPSTREAM.json').read_text()), vim_x_sha256=hashlib.sha256(VIM_TARGET.read_bytes()).hexdigest(), run68_sha256=hashlib.sha256(RUN68_TARGET.read_bytes()).hexdigest(), harness_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(), adapter_sha256=hashlib.sha256((ROOT/'tests/platform_adapt.py').read_bytes()).hexdigest(), compiler_specs_sha256=hashlib.sha256((ROOT/'vim-utf8.specs').read_bytes()).hexdigest(), work_guest=winpath(WORK), work_stored=str(ROOT/'t')), ensure_ascii=False, indent=2), encoding='utf-8')
    records = []
    if args.jobs == 1:
        records = worker(0, names, args.timeout, True)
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
