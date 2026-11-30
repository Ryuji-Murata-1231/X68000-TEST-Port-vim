from pathlib import Path
import json,collections,hashlib,subprocess
r=Path('E:/X68_DEV/projects/vim');o=r/'tests/upstream-suite'
run=json.loads((r/'logs/make-test-final-exit.json').read_text());assert run['exit_code']==0
result=json.loads((o/'results.json').read_text());assert all(f['status'] in {'PASS','SKIP'} for f in result['files'])
audit=json.loads((o/'regression-audit.json').read_text());ac=dict(collections.Counter(x['after'] for x in audit));assert len(audit)==162
fc=result['file_counts'];cc=result['case_counts'];sha=result['vim_x_sha256']
summary=f"2026-11-30、同じ上流コミットの全323ファイルをX68000用 vim.x で実行し、`make test` は終了コード0で成功しました。ファイルはPASS={fc.get('PASS',0)} / 理由付きSKIP={fc.get('SKIP',0)}、ケースはPASS={cc.get('PASS',0)} / SKIP={cc.get('SKIP',0)}。失敗・異常終了・タイムアウト・未完了は0です。\n\n元の161失敗・1未完了の計162ファイルを個別照合し、現在は"+', '.join(f'{k}={v}' for k,v in ac.items())+'です。\n\n'
summary+='全結果と除外理由は [上流実行結果](tests/upstream-suite/README.md)、元の問題ファイルとの対応は [ファイル照合表](tests/upstream-suite/regression-audit.csv) と [関数照合表](tests/upstream-suite/regression-case-audit.csv)、原因と修正は [調査記録](tests/FIXES.md) に保存しています。\n\n'
summary+='`make test` は上流原本を複製し、Human68kの名前・改行・権限・メモリ・DOSシェルへ適応したスイートを実行します。調整差分は platform-tests.patch / runtest.patch に保存し、失敗を許可して成功終了する処理はありません。GUI・PTY等のOS要件、12 MiBの物理メモリ上限、Normalビルドの無効機能を区別し、理由原文を全件記録しています。`make check` は別途18項目すべて成功しました。\n\n'
p=r/'README.md';s=p.read_text();a=s.index('## 上流テストの結果');b=s.index('## 日本語と改行',a);s=s[:a]+'## 上流テストの結果\n\n'+summary+s[b:];p.write_text(s)
p=r/'tests/FIXES.md';s=p.read_text()+f"\n\n## 最終確認\n\n`make test` 終了コード0。323ファイル、{fc}、ケース{cc}。\n元の162ファイルの現在の判定は {ac}。\n`make check` 18項目成功。XM6で日本語の実入力・編集・保存・再読み込み・正常終了を再確認。\nバイナリSHA256: `{sha}`。詳細は upstream-suite/README.md、\nregression-audit.csv、regression-case-audit.csv、japanese/current/README.md。\n";p.write_text(s)
p=r/'tests/XM6.md';p.write_text(p.read_text()+'\n\n## 修正後の同一バイナリでの再確認\n\n上流テストで使用した修正後のvim.xでも、日本語の実入力・編集・保存・再読み込み・正常終了を確認しました。FILES=64へ変更して再起動し、42個の同時openと最大fd=46も実測しました。[画面・保存データ・ハッシュ](japanese/current/README.md) を参照してください。\n')
git=r/'../../tools/msys64/usr/bin/git.exe'
for tree in ['vim','run68x-vim-reference']:
 status=subprocess.check_output([str(git),'-C',str(r/'../../sources'/tree),'status','--porcelain'],text=True)
 assert not status.strip(),(tree,status)
verification={'date':'2026-11-30','timezone':'Asia/Tokyo','make_test':run,'file_counts':fc,'case_counts':cc,'original_162_files':ac,'all_target_process_exit_codes_zero':True,'manifest_hashes_verified':True,'make_check_count':18,'xm6_current_binary_verified':True,'vim_x_sha256':sha,'upstream_source_trees_pristine':True}
(o/'verification.json').write_text(json.dumps(verification,ensure_ascii=False,indent=2)+'\n')
print(json.dumps(verification,ensure_ascii=False,indent=2))
