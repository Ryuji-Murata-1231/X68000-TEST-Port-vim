from pathlib import Path
s=(Path.cwd()/'diagnose_import_child_v2.py').read_text().replace('iteration-import-child-v2','iteration-import-child-v5')
s=s.replace("\\n  writefile(['shell_error='", "\\n  writefile(['shell_error='")
needle="g:RunVim([], [], '-S Xscript')";a=s.index(needle);b=s.index(needle,a+1)
s=s[:b]+s[b:].replace(needle,"writefile([system('E:\\\\X68_DEV\\\\projects\\\\vim\\\\tools\\\\resprobe.x')], 'resource.log')\\n  "+needle,1)
s=s.replace("(u.OUT/'child-status.txt').write_text(status);", "(u.OUT/'child-status.txt').write_text(status);\n (u.OUT/'resource.txt').write_bytes((td/'resource.log').read_bytes() if (td/'resource.log').exists() else b'');")
(Path.cwd()/'diagnose_import_child_v5.py').write_text(s)
