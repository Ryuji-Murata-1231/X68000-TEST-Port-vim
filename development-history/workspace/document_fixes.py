from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
(r/'tests/FIXES.md').write_text('''# 上流テスト失敗の調査・修正記録

対象は Vim 9.2.1428 / afbacaf4176261df7fb95e46610b6b26d3429860。
修正前の 161 FAIL / 1 INCOMPLETE を含む結果とバイナリは
`baseline-before-fixes/` に保存した。OS 制約でない失敗を除外に読み替えない。

## 共通原因の修正

| 原因 | 修正・検証 |
|---|---|
| run68x の CMPA.W が CCR を16ビット演算として計算 | MC68000 の CMPA はワードのソースを符号拡張して32ビットで比較する。ポインタの下位16ビットが0などの場合に誤った Z/N/V/C を生成し、正しい `let` / `endif` を未認識として扱っていた。`prepare_run68.py` で S_LONG を指定。`cmpa_probe.c` の50条件は修正前37失敗、修正後0失敗。`../logs/cmpa-before.log` / `cmpa-after.log` を保存。|
| DOS_FILES/NFILES の8.3拡張子欄が未初期化 | Newlib stat がこの欄から .x/.z の実行権を判定するため executable() が常に偽になっていた。空白詰めの8.3欄と packed name の両方を設定し、検索ハンドルを解放。専用プローブで .x の拡張子78,20,20と実行権を確認。|
| EXEC の親レジスタ未復元 | 子プログラム呼出し・終了の際に親の D1-D7/A0-A6 を保存・復元。D0 は終了コードを維持。明示した D2/A2 の値が子 xxd 起動後に保たれることを確認。mode 2 の引数なしの場合のコマンドテールも初期化し、実行ファイル不在時は負のエラーを返す。|
| エンディアン設定の欠落 | MC68000 用 WORDS_BIGENDIAN を定義。|
| Human68k を Unix と広告 | 共通コード用 UNIX 定義と `has('unix')` を分離し、後者は偽に変更。`has('human68k')` を追加。Unix 専用の上流テストは上流の条件判定でスキップする。|
| 深い再帰に256 KiBのスタックでは不足 | Newlib のスタック予約を1 MiBに拡張。MC68000 の12 MB構成を想定。|
| テスト起動環境 | 子 Vim に毎回最新バイナリを配置。ワーカーディレクトリ名を `srcN/testdir` に変更し、上流が仮定する `testdir` 名を保持。各ファイルの実行前に、検証済み作業ディレクトリ内の生成 X* だけを削除し、上流の固定 X* フィクスチャを復元。生成器の制限時間を300秒に延長。|

## 再確認

通常の -O2 ビルドに戻し、調査用 fprintf は除去した。
オプション生成器は X68000 用 Vim 上で正常終了し、479778 byte の opt_test.vim を生成した。
`make check` は15項目すべて成功（`../logs/check-after-foundations.log`）。
上流全件の最終結果と実行不能理由は `upstream-suite/` に保存する。
''',encoding='utf-8')
