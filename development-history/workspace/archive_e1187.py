from pathlib import Path
import shutil, json, hashlib

cwd=Path(__file__).resolve().parent
p=Path('E:/X68_DEV/projects/vim')
d=p/'tests/startup-defaults'
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
current='a2693e13450441c6dd1b07550a90b2d2ac0ac7c29cedc050365e98bc06567a85'
assert sha(p/'vim.x')==sha(p/'../../shared/vim.x')==current
before=json.loads((d/'before-startup.json').read_text(encoding='utf-8'))
after=json.loads((d/'after-startup.json').read_text(encoding='utf-8'))
check=json.loads((p/'tests/results.json').read_text(encoding='utf-8'))
assert before['records'][0]['state']['error'].startswith('E1187')
assert after['vim_x_sha256']==current and len(after['records'])==6
assert check['vim_x_sha256']==current and check['count']==20
assert all(r['exit_code']==0 for r in after['records'])
assert all(not r['state']['error'] for r in after['records'] if r['case']!='invalid')
assert next(r for r in after['records'] if r['case']=='invalid')['state']['error'].startswith('E1187')
screens=sorted(cwd.glob('xm6-e1187-*.jpg'))
assert len(screens)==6,[s.name for s in screens]
for source in screens: shutil.copy2(source,d/source.name)
shutil.copy2(cwd/'e1187-README.md',d/'README.md')
shutil.copy2(p/'tests/results.json',d/'check-results.json')
shutil.copy2(p/'os_x68k.c',d/'os_x68k-tested.c')
result=dict(date='2026-11-30',timezone='Asia/Tokyo',status='PASS',vim_x_sha256=current,
            make_check=dict(count=20,status='PASS'),startup_cases=after['records'],
            before_vim_x_sha256=before['vim_x_sha256'],
            xm6=dict(command='vim',arguments=[],startup_error_observed=False,
                     defaults_loaded='A:\\VIM\\defaults.vim',scriptnames_verified=True,
                     help_displayed=True,normal_exit=True,
                     help_warning="'redrawtime' exceeded, syntax highlighting disabled; initial display took minutes",
                     environment='XM6 TypeG 3.38 / EXPERT / 10MHz / 12MiB / Human68k 3.02',
                     input='XM6 software keyboard clicks; no startup script or batch',
                     screenshots=[dict(file=s.name,sha256=sha(s)) for s in screens]),
            source=dict(file='os_x68k.c',sha256=sha(p/'os_x68k.c')),
            runtime_defaults_sha256=sha(p/'../../shared/VIM/defaults.vim'),
            autoexec_sha256=sha(p/'../../shared/AUTOEXEC.BAT'),
            full_upstream_suite_rerun=False)
(d/'results.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')

f=p/'README.md'
s=f.read_text(encoding='utf-8').replace('移植確認19項目','移植確認20項目')
s=s.replace('| make deploy | E:\\X68_DEV\\shared\\vim.x と shared/BIN/diff.x へコピー |',
            '| make deploy | vim.x・補助ツール・公式ランタイムをsharedへ配置 |')
needle='実行ファイルだけで基本編集と Vim script が利用できます。:help、:syntax on、filetype 等のデータが必要な場合は make deploy-runtime を実行し、Human68k で設定してください。'
assert needle in s
s=s.replace(needle,'`make deploy` はvim.xと公式ランタイム（共有先VIMディレクトリ）を一緒に配置します。'
            '通常はHuman68kで `vim` だけで起動できます。VIM/VIMRUNTIMEが未設定なら、実行ファイルの配置から隣のVIMディレクトリを自動検出します。'
            '明示した環境変数は優先します。手動で配置先を変える場合は次のように指定できます。')
needle='既定のユーザー設定ファイルは $HOME/_vimrc です。'
assert needle in s
s=s.replace(needle,'通常起動のE1187とランタイム探索を修正しました。'
            '[原因・回帰テスト・XM6の引数なし起動記録](tests/startup-defaults/README.md)を参照してください。\n\n'+needle)
needle='バックアップ名生成の修正後の `make check` は19項目すべて成功しました。'
assert needle in s
s=s.replace(needle,'通常起動の修正後の `make check` は20項目すべて成功しました。')
f.write_text(s,encoding='utf-8')
for relative,extra in [
    ('tests/FIXES.md','バックアップ修正後の既定設定による保存の回帰試験も通っています。'),
    ('tests/XM6.md','Human68kのプロンプトにソフトウェアキーボードでvimだけを入力し、defaults.vimの読み込み、ヘルプ表示、正常終了を確認しました。'),
    ('PORTING.md','PSPのexe_pathを使うため、PATH経由や別の作業ディレクトリからの起動も配置を基準に探索します。')]:
    f=p/relative
    s=f.read_text(encoding='utf-8')
    s+='\n## 通常起動のE1187修正\n\n'
    s+=('VIM/VIMRUNTIME未設定時に実行ファイルの隣のランタイムを探索する早期初期化を追加し、'
        'make deployでランタイムも一緒に配置するようにしました。明示した環境変数は維持します。'
        '通常起動の6条件を含むmake check 20項目が成功しました。'+extra)
    link='tests/startup-defaults/README.md' if relative=='PORTING.md' else 'startup-defaults/README.md'
    s+=f'[原因・修正・生データ・画面]({link})を参照してください。\n'
    f.write_text(s,encoding='utf-8')
print('PASS: normal startup, six regression cases, make check 20; evidence archived')
