from pathlib import Path
r=Path('/e/X68_DEV/projects/vim');p=r/'tests/subst_helper.py';s=p.read_text()
s=s.replace("k=ctypes.WinDLL('kernel32',use_last_error=True)","k=ctypes.WinDLL('kernel32',use_last_error=True)\nk.QueryDosDeviceW.argtypes=[ctypes.c_wchar_p,ctypes.c_wchar_p,ctypes.c_uint32]\nk.QueryDosDeviceW.restype=ctypes.c_uint32\nk.GetLogicalDrives.restype=ctypes.c_uint32")
s=s.replace("expected='\\\\\\\\??\\\\\\\\'+target", "expected='\\\\??\\\\'+target")
p.write_text(s)
