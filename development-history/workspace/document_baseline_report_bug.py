from pathlib import Path
r=Path('E:/X68_DEV/projects/vim');p=r/'tests/FIXES.md';p.write_text(p.read_text()+'''

## 基準結果の集計不整合

修正前の `test21.in` はFAIL表示だが、保存された `.actual` と上流 `.ok` の
SHA256はいずれも `f42a88ade7906e5298ed6ec0d06fc0d39ad810e81fc088f4582f897eb4257e3c`、
終了コードは0、元の `passed_raw_bytes` もtrueである。
このファイルはVimの不具合として数え直さず、集計の不整合として記録する。
基準のJSONと実出力は変更せず保持し、新しい実行で出力を保存・ハッシュ照合して判定する。
全件レポートはプロセスの終了コード0だけでなく、開始した関数の完了、assert、
旧形式の実出力を検査する。異常終了や時間切れを成功へ置き換えない。
''')
