from pathlib import Path
import shutil,json
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text();s=s.replace('winheight=20 winwidth=20','winheight=1 winwidth=20');p.write_text(s)
# Preserve the completed older binary run before the next --all creates its
# own records. The runner is no longer active when this script is called.
src=r/'tests/upstream-suite';dst=r/'tests/iteration-before-utf8-specs'
assert (src/'results.json').exists() and not dst.exists()
assert json.loads((src/'results.json').read_text())['vim_x_sha256'].startswith('ed42c990')
shutil.move(str(src),str(dst))
(dst/'INTERMEDIATE.md').write_text('''# 中間の全件実行

UTF-8用specs、EXEC後のcwd復元、HOME展開、ヘルプ検索エスケープ保持等の修正前の記録。
323ファイルを完了したが、失敗と時間超過があるため成功扱いにしない。
現在の最終実行は ../upstream-suite を参照。
''',encoding='utf8')
