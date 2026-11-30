from pathlib import Path
import json, shutil, hashlib
p=Path('E:/X68_DEV/projects/vim'); out=p/'tests/help-performance'
t=out/'README.md'; s=t.read_text(encoding='utf-8')
if '## 配布版の関連上流テスト' not in s:
 s=s.replace('## run68xの比較', '''## 配布版の関連上流テスト

upstream-budget は配布版と同一ハッシュの固定バイナリによる再実行。
5ファイルすべて終了コード0、189成功・7スキップ・失敗0・未完了0。
manifest.json、attempts.json、生ログ、test-summary.jsonに保存した。

| 上流ファイル | 成功 | スキップ |
|---|---:|---:|
| test_regexp_latin | 36 | 0 |
| test_regexp_utf8 | 30 | 0 |
| test_syntax | 30 | 3 |
| test_help | 15 | 1 |
| test_filetype | 78 | 3 |

スキップ理由は次の通り。

- Test_syntax_c: 上流のスクリーンダンプを採取する端末試験設備がない。
- Test_syntime / Test_syntime_completion: 配布構成は+profileなし。OSによる実装不能ではない。
- Test_helptag_cmd_readonly: Unixの権限による書き込み拒否を前提とする。
- Test_backup_strip: 拡張子に11個の末尾チルダを作成し、Human68kの3バイト制限を超える。
- Test_pacmanlog_long_extension: log-20250123の11バイト拡張子は作成できない。短い対応形式は別項目で成功。
- Test_cucumber_code_injection: 配布構成はRuby連携なし。

upstream-final / upstream-runtimeは調整途中の別ハッシュであり、配布版の結果に合算しない。
今回、全323ファイルのmake testは再実行していない。以前の全件成功記録を現在版の全件結果とは扱わない。

## run68xの比較''')
t.write_text(s,encoding='utf-8',newline='\n')
st=p/'tests/startup-defaults/README.md'; s=st.read_text(encoding='utf-8')
note='''
## 後続のヘルプ性能修正

上記の初回数分・構文強調時間超過は、この記録の旧バイナリでの結果です。
後続の配布版ではヘルプ定義・CP932走査・再描画計時を修正しました。
通常設定でのXM6再確認、変更した計時の意味、関連上流テストは
[ヘルプ性能の調査記録](../help-performance/README.md)を参照してください。
'''
if '## 後続のヘルプ性能修正' not in s: st.write_text(s+note,encoding='utf-8',newline='\n')
root=p/'README.md'; s=root.read_text(encoding='utf-8')
note='\nヘルプ性能修正版はmake check全22項目成功、関連する上流5ファイルは189成功・7スキップです。全323ファイルのmake testは今回再実行していません。[配布版の検証・除外理由](tests/help-performance/README.md)を参照してください。\n'
if '関連する上流5ファイルは189成功' not in s: root.write_text(s+note,encoding='utf-8',newline='\n')
shutil.copy2(p/'tests/results.json',out/'check-results.json')
assert json.loads((out/'check-results.json').read_text())['count']==22
assert json.loads((out/'release.json').read_text())['vim_x_sha256']==hashlib.sha256((p/'vim.x').read_bytes()).hexdigest()
records=json.loads((out/'upstream-budget/attempts.json').read_text())
assert len(records)==5
for rec in records:
 assert rec['exit_code']==0 and rec['res']
 ends=[e for e in rec['events'] if e.get('event')=='end']
 assert all(not e.get('errors') for e in ends)
 finish=[e for e in rec['events'] if e.get('event')=='finish']
 assert len(finish)==1 and finish[0]['fail']==0 and not finish[0]['errors'] and not finish[0]['pending_errors']
print('Reports updated; release checks and five upstream file results verified')
