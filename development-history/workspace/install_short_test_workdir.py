from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
(r/'tests/subst_helper.py').write_text(r'''"""Native Windows helper for a temporary drive pointing only to this test tree."""
import ctypes,os,subprocess,sys
operation,target=sys.argv[1:3]
target=os.path.abspath(target)
k=ctypes.WinDLL('kernel32',use_last_error=True)
def mapping(drive):
    buffer=ctypes.create_unicode_buffer(32768)
    return buffer.value if k.QueryDosDeviceW(drive,buffer,len(buffer)) else None
if operation=='create':
    mask=k.GetLogicalDrives()
    for letter in 'VWXYZQRSTU':
        drive=letter+':'
        if mask & (1 << (ord(letter)-65)) or mapping(drive): continue
        result=subprocess.run(['subst.exe',drive,target],stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        if result.returncode==0:
            print(drive);break
    else: raise SystemExit('No unused temporary test drive is available')
elif operation=='remove':
    drive=sys.argv[3]
    expected='\\??\\'+target
    actual=mapping(drive)
    if actual is not None and os.path.normcase(actual)==os.path.normcase(expected):
        subprocess.run(['subst.exe',drive,'/D'],check=True)
    elif actual is not None:
        raise SystemExit('Temporary drive was changed; refusing to remove it')
else: raise SystemExit('Unknown operation')
''')
p=r/'tests/upstream_tests.py';s=p.read_text().replace('import argparse','import argparse\nimport atexit',1)
marker='def winpath(path):'
insert='''def setup_short_workdir():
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

'''
assert marker in s;s=s.replace(marker,insert+marker,1)
s=s.replace('def prepare_helpers():\n','def prepare_helpers():\n    setup_short_workdir()\n',1)
s=s.replace("    if args.prepare:\n", "    setup_short_workdir()\n    if args.prepare:\n",1)
p.write_text(s)
