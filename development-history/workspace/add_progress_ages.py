from pathlib import Path
p=Path.cwd()/'full_progress.py';s=p.read_text().replace('import json,collections','import json,collections,time').replace("print('lane',lane,active,progress)","print('lane',lane,active,progress,'age='+str(round(time.time()-p.stat().st_mtime))+'s')");p.write_text(s)
