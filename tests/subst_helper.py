"""Native Windows helper for a temporary drive pointing only to this test tree."""
import ctypes,os,subprocess,sys
operation,target=sys.argv[1:3]
target=os.path.abspath(target)
k=ctypes.WinDLL('kernel32',use_last_error=True)
k.QueryDosDeviceW.argtypes=[ctypes.c_wchar_p,ctypes.c_wchar_p,ctypes.c_uint32]
k.QueryDosDeviceW.restype=ctypes.c_uint32
k.GetLogicalDrives.restype=ctypes.c_uint32
def mapping(drive):
    buffer=ctypes.create_unicode_buffer(32768)
    return buffer.value if k.QueryDosDeviceW(drive,buffer,len(buffer)) else None
if operation=='create':
    mask=k.GetLogicalDrives()
    for letter in 'GHIJKLMNOPF':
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
