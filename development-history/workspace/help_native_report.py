from pathlib import Path
import json,shutil,hashlib
p=Path('E:/X68_DEV/projects/vim'); o=p/'tests/help-performance'; w=Path(__file__).resolve().parent
for file in w.glob('xm6-help-*.jpg'):
 shutil.copy2(file,o/file.name)
if (w/'xm6-help-timeline.json').exists():shutil.copy2(w/'xm6-help-timeline.json',o/'xm6-help-timeline.json')
t=o/'README.md';s=t.read_text(encoding='utf-8')
native='''XM6 TypeG 3.38 / EXPERT / MC68000 10MHz / RAM 12MiB / Human68k 3.02。
WindrvXMのA:共有ドライブから、引数を付けずに `vim` を実入力して起動した。
通常のdefaults.vim、構文強調有効、redrawtime=2000、background=light、encoding=cp932。
vimrcやマッピングによる検証用設定は使っていない。

1. 初回 `:h` は警告なしで見出し・タグ・リンクを表示。最終色定義では39.155秒後の
   観察時に表示完了していた。これは入力から確認までの上限で、厳密な描画完了時刻ではない。
   以前の数分から短縮したが、10MHz上で即時表示になるという結果ではない。
2. Ctrl+Dでスクロール、ggで先頭へ移動。`/bars` を検索し、Ctrl+]で246行のタグへ移動、
   Ctrl+Tで10行へ復帰した。画面はverified-scroll / top / bars / return。
3. `:h help` で以前に時間超過したhelphelp.txtを表示し、Ctrl+Dで26行へ移動。
   最終色定義では例の `:help options` も背景と区別して読めることを確認した。
4. `:q`でヘルプを閉じ、`:h`で再表示。本文と色分けが戻り、時間超過の警告はない。
5. 最後に読み取り専用の `:so hs` でオプション・messages・scriptnamesを記録。
   このファイルは設定変更、マッピング、ナビゲーションを行わない（STATE.EX）。
   xm6-state.jsonでerror/warningは空、syntax/current_syntax=help、redrawtime=2000を確認した。
6. `:qa`でHuman68kへ正常復帰した。

verified-*画面は同じ配布バイナリ・色リンク最終調整前のランタイムによるリンク操作等の記録。
color-*画面はrelease.jsonと一致する最終ランタイムの再試験。
その他のrelease-* / ascii-* / compact-*等は調整途中であり、最終版の証拠には用いない。
HCPU.LOGを出す診断版と異なり、配布版では診断ログを生成していない。

![引数なしの通常起動](xm6-help-color-plain-command.jpg)
![最終ランタイムの初回ヘルプ](xm6-help-color-main-help.jpg)
![検索したタグへ移動](xm6-help-verified-bars.jpg)
![タグ移動から復帰](xm6-help-verified-return.jpg)
![コード例を含む詳細ヘルプ](xm6-help-color-example-visible.jpg)
![閉じたヘルプを再表示](xm6-help-color-reopened.jpg)
![Human68kへ正常復帰](xm6-help-color-finished.jpg)
'''
assert '確認結果と画面を作業完了時に追記する。' in s
t.write_text(s.replace('確認結果と画面を作業完了時に追記する。',native),encoding='utf-8',newline='\n')
state=json.loads(Path('E:/X68_DEV/shared/HSTATE.TXT').read_text(encoding='cp932'))
assert state['error']=='' and state['warning']=='' and 'redrawtime' not in state['messages']
assert state['syntax']==state['current']=='help' and state['redrawtime']==2000 and state['encoding']=='cp932' and state['compatible']==0
assert 'defaults.vim' in state['scripts'] and 'helpcode.vim' in state['scripts']
assert not Path('E:/X68_DEV/shared/HCPU.LOG').exists()
(o/'xm6-state.json').write_text(json.dumps(state,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
shutil.copy2('E:/X68_DEV/shared/HSTATE.TXT',o/'xm6-state-raw.txt')
for n in ['vim.x']:
 assert hashlib.sha256((p/n).read_bytes()).hexdigest()==hashlib.sha256((Path('E:/X68_DEV/shared')/n).read_bytes()).hexdigest()
release=json.loads((o/'release.json').read_text())
for n,h in release['runtime_sha256'].items():assert hashlib.sha256((Path('E:/X68_DEV/shared/VIM')/n).read_bytes()).hexdigest()==h
print('Native evidence archived and final deployment hashes verified')
