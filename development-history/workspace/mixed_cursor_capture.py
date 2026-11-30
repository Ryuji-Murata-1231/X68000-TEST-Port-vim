from pathlib import Path
import json,sys,hashlib,shutil
p=Path('E:/X68_DEV/projects/vim');o=p/'tests/cursor-visibility/mixed-input';work=Path('E:/X68_DEV/shared/MIXCUR')
expected={
 '01-input':['日本語a1ｶﾅ','ｶﾅb2漢字'],
 '02-delete-wide':['日本語a1ｶﾅ','ｶﾅb2字'],
 '03-delete-kana':['日本語a1ｶﾅ','ｶb2字'],
 '04-delete-ascii':['日本語a1ｶﾅ','ｶ2字'],
 '05-split-kana':['日本語a1ｶﾅ','ｶ','2字'],
 '06-split-wide':['日本語','a1ｶﾅ','ｶ','2字'],
 '07-reopened':['日本語','a1ｶﾅ','ｶ','2字'],
}
stage=sys.argv[1];data=(work/'OUT.TXT').read_bytes();text=data.decode('cp932',errors='strict');assert text.splitlines()==expected[stage],(stage,repr(text))
newline='\r\n' if b'\r\n' in data else '\n';assert data==(newline.join(expected[stage])+newline).encode('cp932'),(stage,data)
shutil.copy2(work/'OUT.TXT',o/(stage+'.txt'))
record=dict(stage=stage,lines=expected[stage],size=len(data),sha256=hashlib.sha256(data).hexdigest(),hex=data.hex(' '),newline='CRLF' if newline=='\r\n' else 'LF')
(o/(stage+'.json')).write_text(json.dumps(record,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print(json.dumps(record,ensure_ascii=False))
