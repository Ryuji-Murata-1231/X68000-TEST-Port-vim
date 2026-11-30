from pathlib import Path
import json
r=Path('E:/X68_DEV/projects/vim/tests').resolve()
p=(r/'upstream-suite').resolve();dst=(r/'iteration-full-before-ioctrl').resolve()
assert p.parent==r and dst.parent==r and not dst.exists()
records=[]
for file in sorted(p.glob('attempts-*.json')):records+=json.loads(file.read_text(encoding='utf8'))
(p/'attempts.json').write_text(json.dumps(records,ensure_ascii=False,indent=2),encoding='utf8')
(p/'INTERMEDIATE.md').write_text('診断用の中間記録。途中の再ビルドを含み、最終判定には使用しない。IOCTRL がリダイレクト後も標準入力をコンソールと返す原因を確認し、この実行を停止して新しい全件実行へ切り替えた。完了しなかった関数を成功へ読み替えない。\n',encoding='utf8')
p.rename(dst)
print('Preserved',len(records),'intermediate attempts in',dst)
