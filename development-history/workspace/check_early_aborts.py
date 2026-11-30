from pathlib import Path
p=Path.cwd()/'full_progress.py';s=p.read_text();s=s.replace("  for e in rec.get('events',[]):", "  active=None\n  for e in rec.get('events',[]):\n   if e['event']=='begin': active=e['test']\n   if e['event']=='end': active=None")
s=s.replace("print('recorded files:'", "  if active and active!='Test_zz_quit_detected()':bad.append((rec['file'],active,'NO END: exit='+str(rec['exit_code'])))\nprint('recorded files:'")
p.write_text(s);compile(s,str(p),'exec')
