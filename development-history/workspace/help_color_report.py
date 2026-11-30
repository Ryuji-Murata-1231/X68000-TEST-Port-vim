from pathlib import Path
import json,hashlib,shutil
p=Path('E:/X68_DEV/projects/vim');o=p/'tests/help-performance'
release=dict(vim_x_sha256=hashlib.sha256((p/'vim.x').read_bytes()).hexdigest(),runtime_sha256={n:hashlib.sha256((p/'runtime'/n).read_bytes()).hexdigest() for n in ['syntax/help.vim','syntax/helpcode.vim','filetype.vim']})
(o/'release.json').write_text(json.dumps(release,indent=2)+'\n',encoding='utf-8')
summary=json.loads((o/'test-summary.json').read_text())
records=json.loads((o/'upstream-color/attempts.json').read_text()); stats=[]
assert len(records)==2
for r in records:
 assert r['exit_code']==0 and r['res']
 end=[e for e in r['events'] if e.get('event')=='end']; finish=[e for e in r['events'] if e.get('event')=='finish']
 assert end and all(not e.get('errors') for e in end)
 assert len(finish)==1 and finish[0]['fail']==0 and not finish[0]['errors'] and not finish[0]['pending_errors']
 stats.append(dict(file=r['file'],passed=sum(not e.get('skipped',False) for e in end),skipped=sum(e.get('skipped',False) for e in end),reasons=[dict(test=e['test'],reason=e.get('reason')) for e in end if e.get('skipped')]))
manifest=json.loads((o/'upstream-color/manifest.json').read_text());assert manifest['vim_x_sha256']==release['vim_x_sha256'] and manifest['runtime_sha256']==release['runtime_sha256']
summary['upstream-color']=dict(manifest=manifest,files=stats)
(o/'test-summary.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
shutil.copy2(p/'tests/results.json',o/'check-results.json')
t=o/'README.md';s=t.read_text(encoding='utf-8')
s=s.replace('upstream-budget は配布版と同一ハッシュの固定バイナリによる再実行。','upstream-budget は配布版と同一ハッシュの固定バイナリによる再実行（ヘルプの色リンクを最終調整する前）。')
s=s.replace('upstream-final / upstream-runtimeは調整途中', '''色リンクのみの最終変更後は、upstream-colorでtest_help / test_syntaxを再実行し、
45成功・4スキップ・失敗0、両ファイル終了コード0を確認した。こちらのmanifestは
実行ファイルと最終ランタイム双方のハッシュがrelease.jsonと一致する。
Latin/UTF-8正規表現・ファイルタイプの実装は色調整から変更していない。

upstream-final / upstream-runtimeは調整途中''')
s=s.replace('7.12秒 | 0.75秒','6.65秒 | 0.58秒').replace('0.81秒 | 0.07秒','0.65秒 | 0.06秒')
s=s.replace('## 強調表示の範囲','''XM6の標準パレットではCommentのANSI青（ctermfg=4）が背景と同化し、コード例が
見えなくなることも確認した。helpExample、helpCommand、x68HelpCommentを、既に見える
見出し色PreProcへリンクした。通常設定のbackground=lightは変更しない。
変更前の診断はbefore-color-hcolor.txt、表示は最終XM6画面を参照する。

## 強調表示の範囲''')
s=s.replace('チェックの結果はcheck-final.log','チェックの結果はcheck-color.log（色修正前はcheck-final.log）')
t.write_text(s,encoding='utf-8',newline='\n')
print('Final runtime hashes and upstream color checks verified',stats)
