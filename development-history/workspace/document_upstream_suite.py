from pathlib import Path
import json
import shutil

root=Path('E:/X68_DEV/projects/vim')
stage=Path(__file__).parent
for filename in ['upstream_tests.py','upstream_report.py']:
    shutil.copy2(stage/filename,root/'tests'/filename)
readme=root/'README.md'
text=readme.read_text(encoding='utf-8')
if '| make test |' not in text:
    text=text.replace('| make check | 実際の vim.x を run68x で動かす機能検証 |', '| make check | 実際の vim.x を run68x で動かす移植確認15項目 |\n| make test | Vim 上流テストスイートを実行し、失敗が残れば非ゼロで終了 |')
if '## 上流テストの結果' not in text:
    position='## 日本語と改行\n'
    section='''## 上流テストの結果

2026-11-30 に同じコミットの上流テストを X68000 用 vim.x と専用 run68x で実行しました。**上流テストは全件成功していません。** 従来の make check（15項目成功）とは検証範囲が異なります。

ファイル・関数ごとの成功、失敗、スキップ、異常終了、タイムアウトと実行不能理由は [上流テスト実行記録](tests/upstream-suite/README.md) を参照してください。未実装の OS 機能によるスキップと、未解決の不具合を分けて記録しています。

make test で再実行できます。TEST_JOBS（既定4）と TEST_TIMEOUT（関数間の無進捗制限、既定45秒）を指定可能です。上流原本を変更せず、短い作業パス t にテストを複製し、tests/upstream-suite に結果を保存します。現在の失敗を許可して成功終了する処理は入れていません。

'''
    text=text.replace(position,section+position)
readme.write_text(text,encoding='utf-8')
port=root/'PORTING.md'
text=port.read_text(encoding='utf-8')
if '## 上流スイートによる追加検証' not in text:
    text+='''
## 上流スイートによる追加検証

2026-11-30 に make test を追加し、同じコミットの上流テストを MC68000/Newlib バイナリで実行しました。上流スイートは全件成功しておらず、従来の移植確認15項目の成功を完全互換の根拠にはできません。詳細な実測と原文ログは [上流テスト実行記録](tests/upstream-suite/README.md) に保存しています。

- GUI・PTY・非同期 job/channel・Unix/Windows 固有機能などの上流スキップは理由を保持。
- 構成で無効な機能、外部ツールの未導入／実行検出、生成器の失敗を、X68000 で原理的に実装不可能な仕様とは区別。
- assert 不一致、スクリプト例外、途中終了、タイムアウトは未解決のまま記録し、成功や OS 理由のスキップに変更していません。
- 共通コード用の UNIX マクロにより実測 has('unix')=1 となる一方、Human68k は POSIX OS ではありません。has('reltime')=0 でも exists('*reltimefloat')=1 です。この機能広告の不整合が上流の条件チェックにも影響します。
- 上流オプションテストの生成器はターゲット Vim で試行し、生成の成否も記録します。

製品 vim.x のコード・ビルド・配置はこの追加検証では変更していません。テストの停止後は残りの関数を新しい Vim で実行し、停止した関数の記録は保持しています。run68x の結果は実機や XM6 のハードウェア確認を代替しません。
'''
port.write_text(text,encoding='utf-8')
ignore=root/'.gitignore'
text=ignore.read_text() if ignore.exists() else ''
if '/t/' not in text.splitlines():
    ignore.write_text(text.rstrip()+'\n/t/\n')
print('Documented upstream suite and ignored generated short-path workspace')
