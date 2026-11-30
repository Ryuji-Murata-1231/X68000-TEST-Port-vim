from pathlib import Path
s=(Path.cwd()/'diagnose_import_child_v2.py').read_text().replace('iteration-import-child-v2','iteration-import-child-v4').replace("u.worker(28,", "u.worker(29,").replace("src28/testdir", "src29/testdir")
needle="g:RunVim([], [], '-S Xscript')";a=s.index(needle);b=s.index(needle,a+1)
s=s[:b]+s[b:].replace(needle,"g:RunVim([], [], '-S Xscript > child-shell.log')",1)
s=s.replace("(u.OUT/'child-status.txt').write_text(status);", "(u.OUT/'child-status.txt').write_text(status);\n (u.OUT/'child-output.bin').write_bytes((td/'child-shell.log').read_bytes() if (td/'child-shell.log').exists() else b'');")
(Path.cwd()/'diagnose_import_child_v4.py').write_text(s)
