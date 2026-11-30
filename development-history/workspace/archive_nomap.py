from pathlib import Path
import hashlib
import shutil

cwd = Path(__file__).resolve().parent
project = Path('E:/X68_DEV/projects/vim')
shared = Path('E:/X68_DEV/shared')
dest = project / 'tests/japanese/no-mapping'
assert not dest.exists(), 'Refuse to overwrite an existing evidence package'
expected_sha = 'c2e520f1016e1cab8ecdb00c5a7e3c19c42981e92adfd75d5e258218474d83d6'
for executable in [project/'vim.x', shared/'vim.x']:
    actual = hashlib.sha256(executable.read_bytes()).hexdigest()
    assert actual == expected_sha, (executable, actual)
    print(executable, actual)
dest.mkdir(parents=True)
for name in ['KEYS.LOG', 'OUT.TXT', 'BEFORE.TXT', 'N01.TXT', 'N02.TXT', 'N03.TXT', 'N04.TXT', 'N05.TXT']:
    shutil.copy2(shared/'JPNOMAP'/name, dest/name)
shutil.copy2(shared/'N.BAT', dest/'N.BAT')
shutil.copy2(cwd/'verify_nomap.py', dest/'verify.py')
shutil.copy2(cwd/'nomap-README.md', dest/'README.md')
for screenshot in cwd.glob('xm6-nomap-*.jpg'):
    shutil.copy2(screenshot, dest/screenshot.name)

for relative, link in [('tests/japanese/README.md', 'no-mapping/README.md'),
                       ('tests/XM6.md', 'japanese/no-mapping/README.md')]:
    p = project/relative
    current = p.read_text(encoding='utf-8')
    heading = '## マッピングなし・検索語と置換語も日本語実入力'
    assert heading not in current
    p.write_text(current.rstrip() + '\n\n' + heading + '\n\n'
                 '2026-11-30、検証用マッピングも初期化スクリプトも使わず、空バッファへの日本語2行、'
                 '検索語「日本語」、置換コマンド内の検索語と置換語「国語」を、それぞれXM6のASK68Kで新規実入力しました。'
                 '検索・全行置換・Undo・Redo・保存・再読み込み後の全バイト一致を確認しました。'
                 'ただし、既定設定の最初の上書き保存はE509となり、`:set bex=.bak` による回避設定が必要でした。'
                 '結果はPASS_WITH_SETTINGです。通常の `:w` を使用し、強制保存はしていません。'
                 f'[手順・問題と回避設定・キー記録・画面27枚]({link}) を参照してください。\n', encoding='utf-8')

p = project/'README.md'
current = p.read_text(encoding='utf-8')
needle = '- 既定の encoding は cp932（Shift JIS）。半角カナと全角文字の境界を専用に判定します。'
assert current.count(needle) == 1
notice = ('- XM6のマッピングなし実入力試験で、既定のバックアップ拡張子による上書き時にE509を確認しました。'
          '現時点では `:set backupext=.bak`（設定ファイルでは `set backupext=.bak`）を推奨します。'
          'この設定で通常の `:w`、検索置換、Undo/Redo、再読み込みまで確認しました。'
          '[問題・回避設定・証拠](tests/japanese/no-mapping/README.md) を参照してください。\n')
assert notice not in current
p.write_text(current.replace(needle, notice+needle), encoding='utf-8')
print('Archived evidence and updated documentation:', dest)
