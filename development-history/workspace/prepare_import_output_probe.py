from pathlib import Path
p=Path.cwd()/'diagnose_import_child_v2.py';s=p.read_text().replace('iteration-import-child-v2','iteration-import-child-v3').replace("'-S Xscript'", "'-S Xscript > child-shell.log'")
s=s.replace("(u.OUT/'child-status.txt').write_text(status);", "(u.OUT/'child-status.txt').write_text(status);\n (u.OUT/'child-output.bin').write_bytes((td/'child-shell.log').read_bytes() if (td/'child-shell.log').exists() else b'');")
(Path.cwd()/'diagnose_import_child_v3.py').write_text(s)
