from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/upstream_report.py');s=p.read_text().replace('本構成12 MiBのメモリ上限（縮小した同等検査も実行）','本構成12 MiBのメモリ上限（個別の代替検査はFIXES.md参照）');p.write_text(s)
p=Path.cwd()/'audit_final_results.py';s=p.read_text();anchor="assert new['planned_files']==323";pos=s.index(anchor);s=s[:pos]+"attempts=json.loads((o/'attempts.json').read_text())\nassert all(rec['exit_code']==0 for rec in attempts),[(rec['file'],rec['exit_code']) for rec in attempts if rec['exit_code']!=0]\n"+s[pos:];p.write_text(s);compile(s,str(p),'exec')
