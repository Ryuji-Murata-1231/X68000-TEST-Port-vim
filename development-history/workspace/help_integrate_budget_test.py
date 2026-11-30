from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
(p/'tests/timeout_check.py').write_bytes(b'''"""Link and exercise the production timer functions, not a copied model."""
from pathlib import Path
import subprocess
ROOT=Path(__file__).resolve().parents[1]
def check_timeout():
    binary=ROOT/'tests/work/tmbudget.x'
    subprocess.run(['m68k-xelf-gcc','-m68000','-O2','-ffunction-sections','-fdata-sections','-Wl,--gc-sections','-o',str(binary),str(ROOT/'tests/timebudget.c'),str(ROOT/'build/obj/os_x68k.o')],check=True)
    r=subprocess.run([str(ROOT/'tools/run68.exe'),str(binary)],cwd=ROOT/'tests/work',stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=5)
    (ROOT/'tests/help-performance/timeout-check.log').write_bytes(r.stdout)
    assert r.returncode==0 and b'PASS: cumulative syntax budget' in r.stdout,r.stdout
''')
t=p/'tests/check.py';s=t.read_text();needle='from startup_check import check_startup'
s=s.replace(needle,"from timeout_check import check_timeout\ncheck_timeout()\nresults.append('timeout')\n\n"+needle,1);t.write_bytes(s.encode('utf-8'))
t=p/'os_x68k.c';s=t.read_text().replace('    regexp_remaining=(msec+9)/10;', '    regexp_remaining=msec > 0 ? (unsigned long)msec/10+(msec%10 != 0) : 0;')
s=s.replace('        FILE *f=fopen("HCPU.LOG","a");', '        unsigned long window_elapsed=ticks()-regexp_window_started;\n        FILE *f=fopen("HCPU.LOG","a");').replace('ticks()-regexp_window_started,regexp_match_ticks,regexp_calls,regexp_expired', 'window_elapsed,regexp_match_ticks,regexp_calls,regexp_expired')
t.write_bytes(s.encode('utf-8'))
