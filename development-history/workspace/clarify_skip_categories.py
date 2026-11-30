from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/upstream_report.py');s=p.read_text();s=s.replace("    if any(x in reason for x in ['gui', 'x11', 'wayland', 'two clipboards', 'clipboard']):", "    if any(x in reason for x in ['12 mib', '12 mb', '268435466', '200000 completion', '65535 dictionaries']):\n        return '本構成12 MiBのメモリ上限（縮小した同等検査も実行）'\n    if any(x in reason for x in ['18+3', 'three-byte extension', 'eleven-byte extension', 'filename;']):\n        return 'Human68kのファイル名・文字制限（原文を参照）'\n    if any(x in reason for x in ['gui', 'x11', 'wayland', 'two clipboards', 'clipboard']):")
s=s.replace('タイマ・計時・プロファイル（現行移植で未実装／無効）','タイマ・計時・プロファイル関連の個別条件（原文を参照）')
p.write_text(s)
