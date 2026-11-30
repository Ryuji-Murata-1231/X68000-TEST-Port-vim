from pathlib import Path
import json,shutil,hashlib
p=Path('E:/X68_DEV/projects/vim');out=p/'tests/help-performance'
shutil.copy2(p/'tests/results.json',out/'check-results.json')
benchmark=json.loads((out/'benchmark.json').read_text())
assert benchmark[-1]['state']['error']==''
metadata=dict(vim_x_sha256=hashlib.sha256((p/'vim.x').read_bytes()).hexdigest(),runtime_sha256={name:hashlib.sha256((p/'runtime'/name).read_bytes()).hexdigest() for name in ['syntax/help.vim','syntax/helpcode.vim','filetype.vim']})
(out/'release.json').write_bytes((json.dumps(metadata,indent=2)+'\n').encode('utf-8'))
t=out/'README.md';s=t.read_text()
s=s.replace('チェックの結果はcheck-final.log', 'make checkは終了コード0、全22項目成功。\nチェックの結果はcheck-final.log')
idx=s.index('## XM6で通常設定の表示・操作を確認')
extra='''## run68xの比較

同じホストで順番に実行した制御試験（benchmark.json）。defaults.vimとCP932、
redrawtime=2000を用いる。端末・エミュレータの違いがあるのでXM6の秒数への換算はしない。

| 処理 | 修正前 | 配布版 |
|---|---:|---:|
| 初回help処理 | 7.12秒 | 0.75秒 |
| redraw! | 0.81秒 | 0.07秒 |
| v:errmsg | E403 | 空 |

配布版のSHA256は `377292e716bbfa5a8bd32dd290241f12db173a1a4146bab3ab1588d6b6967350`。
ランタイムのハッシュはrelease.json。make deployでshared/vim.xとshared/VIMへ配置した。

'''
s=s[:idx]+extra+s[idx:];t.write_bytes(s.encode('utf-8'))
t=p/'README.md';s=t.read_text().replace('移植確認20項目','移植確認22項目')
needle='通常起動のE1187とランタイム探索を修正しました。'
idx=s.index(needle);end=s.index('\n',idx)
s=s[:end]+'''\n\nヘルプの読み込み・文字走査・再同期を軽量化しました。X68000の再描画時の制限は、正規表現照合の累積時間で計測します（既定redrawtime=2000）。上流の描画全体に対する計時との違い、簡略化した色分け、検証結果は[ヘルプの調査記録](tests/help-performance/README.md)を参照してください。'''+s[end:]
t.write_bytes(s.encode('utf-8'))
t=p/'PORTING.md';s=t.read_text()+'''\n## ヘルプの性能と再描画時の計時\n\n軽量なヘルプ構文定義、CP932走査、同期点の変更を実施しました。再描画中の正規表現の制限は、描画・レイアウトの時間を含めず、ウィンドウ全体の照合時間を累積します。パターンごとの制限の再開始ではありません。通常検索の実時間制限は維持しています。これは上流との差です。構文定義の範囲、10msの計時分解能、試験と除外理由は[調査記録](tests/help-performance/README.md)を参照してください。\n''';t.write_bytes(s.encode('utf-8'))
