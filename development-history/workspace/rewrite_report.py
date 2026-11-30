from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/upstream_report.py');s=p.read_text()
a=s.index('    lines=[\n')
b=s.index("    (OUT / 'README.md').write_text",a)
s=s[:a]+'''    failed_files=[f for f in file_results if f['status'] not in {'PASS','SKIP'}]
    lines=['# Vim 上流テストスイート実行結果','',
        '確認日: 2026-11-30（日本時間）。'+('全対象ファイルは PASS または理由付き SKIP。make test は成功。' if not failed_files else '未解決の失敗あり。make test は非ゼロ終了。失敗を OS 理由のスキップへ読み替えない。'),'',
        '## 実行条件','',
        f'- Vim {manifest["upstream"]["version"]}, `{manifest["upstream"]["commit"]}`。',
        f'- vim.x SHA256: `{manifest["vim_x_sha256"]}`。',
        '- 実際の MC68000 / elf2x68k Newlib バイナリ、専用 run68x、12 MB RAM。ホスト版 Vim による代用なし。',
        f'- {len(manifest["names"])}ファイル、{manifest["jobs"]}ワーカー、関数イベントの無進捗制限{manifest["timeout"]}秒。オプション生成器もターゲット Vim で実行。',
        '- 通常モード -S runtest.vim で上流の assert とチェック関数を使用。TEST_MAY_FAIL は空。失敗関数の再試行による成功への置換なし。',
        '- 各ワーカー名は srcN/testdir。子 Vim は毎回最新ビルド。生成 X* フィクスチャは次のファイルの前に清掃。正式な上流 runtime と filetype.vim を使用。',
        '- 上流のテスト初期化は UTF-8。Human68k の画面が UTF-8 日本語を表示できるという意味ではない。',
        '- Human68k の DOS 改行既定に合わせ、test_write_binary_file の win32 条件へ human68k を追加。CRLF の期待バイト列自体は上流のまま。platform-tests.patch に差分を保存。',
        '- 旧形式 .in は上流 dotest.in で実行。比較時の CRLF→LF 正規化と生データ・ハッシュを保持。',
        '- 過去の失敗は ../baseline-before-fixes、途中の CPU 修正後の記録は ../iteration-cpu-only。現在の集計は attempts.json だけから生成。','',
        '## 集計','', '| 単位 | 判定 | 数 |','|---|---|---:|']
    for unit,counts in [('ファイル',result['file_counts']),('関数・旧形式ケース',result['case_counts'])]:
        for status,count in counts.items():
            lines.append(f'| {unit} | {status} | {count} |')
    lines+=['','PASS は上流 assert 成功、SKIP は実行時の理由付き条件判定。FAIL / ABORT / TIMEOUT / INCOMPLETE / NOT_RUN は未解決として終了判定に含める。プロセスの終了コード0だけでは成功にしない。','',
        '## 修正した原因','',
        '[修正記録](../FIXES.md) に再現証拠と変更を保存。CMPA.W の CCR、DOS_FILES の拡張子欄、EXEC のレジスタ・ハンドル、標準 DUP/DUP2、BIND シェル展開、DOS 構文のフィルタと引用符、末尾区切り付き stat、読み取り専用バックアップ削除、スタック、IOCS 計時、タイマの typeahead 通知を修正した。','',
        '## 実行できないもの・条件による除外','',
        '| 要件 | Human68k の条件 |','|---|---|',
        '| GUI | テキスト画面版という要求に従い含めない。 |',
        '| PTY、job/channel、非同期プロセス、:terminal、画面ダンプ | 標準 Human68k / この Newlib に fork、PTY、POSIX 非同期パイプがない。DOS EXEC は同期実行。 |',
        '| X11/Wayland、OS クリップボード、clientserver、Unix シグナル・ジョブ制御 | 対応する標準 OS API がない。 |',
        '| ACL、所有者・グループ、xattr、リンク | 通常の Human68k ファイルシステムはこれらの Unix 属性・リンク機構を持たない。読み取り専用属性を使用。 |',
        '| 巨大ファイル test_largefile | 4,000,000,000 byte を作成する手動専用テスト。Newlib off_t は符号付き32ビット。上流の通常対象にも含まれない。 |',
        '| 別 OS 固有試験 | CheckUnix / Windows / macOS 等の上流判定に従う。has(unix) は偽、has(human68k) は真。 |','',
        'Normal ビルドで無効なオプション機能、組み込み言語、未導入の外部ツールは永久的な実装不可能とは区別する。上流スキップの原文は cases.csv / results.json に全件記録。計時機能 reltime / timers は実装済み。',
        'test_expand_dllpath は対応 *dll オプションがない場合に関数を生成しない上流ソース条件として記録する。','',
        '| スキップ分類 | 記録数 |','|---|---:|']
    for category,count in categories.most_common():
        lines.append(f'| {category} | {count} |')
    lines+=['','## ファイル別の結果','', '| ファイル | 判定 | 関数内訳・読み込み時の理由 |','|---|---|---|']
    for f in file_results:
        detail=', '.join(f'{k}={v}' for k,v in f.get('counts',{}).items())
        reasons=f.get('source_errors',[])+f.get('source_skips',[])
        if f.get('process_issues'): reasons.append('PROCESS_ABORT='+str(len(f['process_issues'])))
        if f.get('reason'): reasons.append(f['reason'])
        detail+='; '+'; '.join(reasons) if reasons else ''
        detail=detail.replace('|','\\\\|').replace('\\n',' ')
        lines.append(f'| [{f["file"]}](logs/{Path(f["file"]).stem}.console) | {f["status"]} | {detail} |')
    baseline=ROOT/'tests/baseline-before-fixes/results.json'
    if baseline.exists():
        old=json.loads(baseline.read_text(encoding='utf-8'))
        before=[f for f in old['files'] if f['status'] in {'FAIL','INCOMPLETE'}]
        after={f['file']:f for f in file_results}
        audit=[]
        with (OUT/'regression-audit.csv').open('w',encoding='utf-8-sig',newline='') as handle:
            writer=csv.writer(handle);writer.writerow(['file','before','after','remaining_cases'])
            for f in before:
                current=after.get(f['file'],{'status':'NOT_RUN'})
                remaining=[c for c in cases if c['file']==f['file'] and c['status'] not in {'PASS','SKIP'}]
                audit.append(dict(file=f['file'],before=f['status'],after=current['status'],remaining=remaining))
                writer.writerow([f['file'],f['status'],current['status'],'; '.join(c['test']+': '+'; '.join(c['reasons']) for c in remaining)])
        (OUT/'regression-audit.json').write_text(json.dumps(audit,ensure_ascii=False,indent=2)+'\\n',encoding='utf-8')
        lines+=['','## 以前の161失敗・1未完了との照合','',
            f'修正前の対象{len(before)}ファイルを regression-audit.csv / regression-audit.json で個別照合した。現在の判定: '+', '.join(f'{k}={v}' for k,v in Counter(x['after'] for x in audit).items())+'。']
    lines+=['','## 証拠と再実行','',
        '- make test: 上流全件を再実行し、未解決が残れば非ゼロ終了。make check: 移植確認15項目。',
        '- results.json / cases.csv: 全ファイル・全関数の判定と理由。attempts.json: 各起動の終了コードと開始・終了・assert 記録。manifest.json: 対象・除外・上流版・バイナリハッシュ。',
        '- logs/*.console / *.messages / *.test.log / *.events.json: 実測ログ。旧形式の生出力は *.actual。runtest.patch / platform-tests.patch / xxd-x68k.patch: テスト環境の差分。',
        '- run68x は実コンソール・実機速度・ハードウェアを保証しない。XM6 の日本語入力確認は ../japanese/README.md。','']
'''+s[b:]
p.write_text(s,encoding='utf-8')
