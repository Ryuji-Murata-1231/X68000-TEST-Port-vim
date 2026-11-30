from pathlib import Path
import json,collections
r=Path('E:/X68_DEV/projects/vim/tests');old=json.loads((r/'baseline-before-fixes/results.json').read_text());seen=collections.defaultdict(set);skips=collections.defaultdict(list)
for p in (r/'upstream-suite').glob('attempts-*.json'):
 try:rs=json.loads(p.read_text())
 except (ValueError,OSError):continue
 for rec in rs:
  for e in rec.get('events',[]):
   if e['event']=='discovered':seen[rec['file']].update(e['tests']);skips[rec['file']].extend(e.get('source_skipped',[]))
missing=[]
for c in old['cases']:
 if c['status'] in {'PASS','SKIP'} or c['test']=='old-style':continue
 if c['file'] in seen and c['test'] not in seen[c['file']] and not skips[c['file']]:missing.append((c['file'],c['test']))
print('Original failed functions missing from current discovery without whole-file skip:',len(missing))
print('\n'.join(str(x) for x in missing[:25]))
