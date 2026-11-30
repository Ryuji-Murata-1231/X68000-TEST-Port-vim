from pathlib import Path
import shutil,json,hashlib
p=Path('E:/X68_DEV/projects/vim')
t=p/'Makefile';s=t.read_text().replace('build/runtime.stamp: prepare_runtime.py $(UPSTREAM)/runtime/autoload/getscript.vim','build/runtime.stamp: prepare_runtime.py runtime/syntax/help.vim runtime/syntax/helpcode.vim $(UPSTREAM)/runtime/autoload/getscript.vim $(UPSTREAM)/runtime/filetype.vim');t.write_bytes(s.encode('utf-8'))
# Retain reproducible controlled benchmarks with the test evidence.
s=Path('help_benchmark_final.py').read_text().replace("p=Path('E:/X68_DEV/projects/vim');out=p/'tests/help-performance'", "p=Path(__file__).resolve().parents[2];out=p/'tests/help-performance'")
(p/'tests/help-performance/benchmark.py').write_bytes(s.encode('utf-8'))
log=p/'../../shared/HTIME.LOG'
if log.exists():
 shutil.copy2(log,p/'tests/help-performance/timer-probe.log');log.unlink()
# Archive the final test result independently of the next make check.
if (p/'tests/results.json').exists():shutil.copy2(p/'tests/results.json',p/'tests/help-performance/check-results.json')
