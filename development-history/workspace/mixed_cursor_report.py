from pathlib import Path
import hashlib
import json
import shutil

project = Path('E:/X68_DEV/projects/vim')
out = project / 'tests/cursor-visibility/mixed-input'
guest = Path('E:/X68_DEV/shared/MIXCUR')
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
expected = {
    '01-input': ['日本語a1ｶﾅ', 'ｶﾅb2漢字'],
    '02-delete-wide': ['日本語a1ｶﾅ', 'ｶﾅb2字'],
    '03-delete-kana': ['日本語a1ｶﾅ', 'ｶb2字'],
    '04-delete-ascii': ['日本語a1ｶﾅ', 'ｶ2字'],
    '05-split-kana': ['日本語a1ｶﾅ', 'ｶ', '2字'],
    '06-split-wide': ['日本語', 'a1ｶﾅ', 'ｶ', '2字'],
    '07-reopened': ['日本語', 'a1ｶﾅ', 'ｶ', '2字'],
}
environment = json.loads((out / 'environment.json').read_text(encoding='utf-8'))
assert sha(project / 'vim.x') == environment['vim_x_sha256']
assert sha(Path('E:/X68_DEV/shared/vim.x')) == environment['shared_x_sha256']
records = []
for stage, lines in expected.items():
    p = out / (stage + '.txt')
    assert p.read_bytes() == ('\r\n'.join(lines) + '\r\n').encode('cp932'), stage
    rec = json.loads((out / (stage + '.json')).read_text(encoding='utf-8'))
    assert rec['sha256'] == sha(p) and rec['size'] == p.stat().st_size
    records.append(rec)
assert (out / '06-split-wide.txt').read_bytes() == (out / '07-reopened.txt').read_bytes()
assert (guest / 'OUT.TXT').read_bytes() == (out / '07-reopened.txt').read_bytes()
state = json.loads((guest / 'STATE.LOG').read_bytes().decode('utf-8'))
assert state['lines'] == expected['07-reopened']
assert (state['line'], state['bytecol'], state['virtcol']) == (2, 3, 3)
assert state['encoding'] == 'cp932' and state['fileformat'] == 'dos'
assert state['term'] == 'x68k' and state['modified'] == 0
assert state['error'] == state['warning'] == ''
assert state['vi'] == list(b'\x1b[>5h') and state['ve'] == list(b'\x1b[>5l')
for filename in ('KEYS.LOG', 'STATE.LOG', 'OUT.TXT'):
    shutil.copy2(guest / filename, out / filename)
keys = (out / 'KEYS.LOG').read_bytes()
assert keys.startswith(b'i' + '日本語a1ｶﾅ\rｶﾅb2漢字'.encode('cp932') + b'\x1b')
assert keys.endswith(b':e\r:w\r:so s\r:q\r')
# Vim records K_IGNORE as an internal three-byte sequence after Escape.
readable = keys.replace(b'\x80\xfd5', b'<K_IGNORE>').decode('cp932')
readable = readable.replace('\x1b', '<Esc>').replace('\r', '<CR>\n')
(out / 'keys-readable.txt').write_text(readable + '\n', encoding='utf-8')
(out / 'state.json').write_text(json.dumps(state, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
screens = sorted(Path.cwd().glob('xm6-mixed-*.jpg'))
assert len(screens) >= 40
for p in screens:
    shutil.copy2(p, out / p.name)
result = dict(
    date='2026-11-30',
    status='PASS',
    native_input=True,
    no_paste=True,
    no_input_replay=True,
    no_validation_mappings=True,
    binary_unchanged=True,
    vim_x_sha256=environment['vim_x_sha256'],
    saved_stages=records,
    final_state=state,
    observed_cursor_positions=[
        [2, 1], [2, 2], [2, 3], [2, 4], [2, 5], [2, 7],
        [2, 5], [1, 5], [2, 5]
    ],
    visual_checks={
        'fullwidth_cursor_on_and_off': ['xm6-mixed-move-wide-blink-1.jpg', 'xm6-mixed-move-wide-blink-0.jpg'],
        'halfwidth_kana_cursor_on_and_off': ['xm6-mixed-move-kana-blink-1.jpg', 'xm6-mixed-move-kana-blink-0.jpg'],
        'digit_cursor_on_and_off': ['xm6-mixed-move-digit-blink-1.jpg', 'xm6-mixed-move-digit-blink-0.jpg'],
        'split_after_kana': 'xm6-mixed-split-kana-insert.jpg',
        'split_after_fullwidth': 'xm6-mixed-split-wide-insert.jpg',
        'reopened_saved': 'xm6-mixed-reopened-saved.jpg',
        'normal_exit': 'xm6-mixed-finished.jpg',
    },
    keylog_bytes=len(keys),
    screenshot_count=len(screens),
    build_and_make_check_rerun=False,
    full_upstream_suite_rerun=False,
)
(out / 'results.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
doc = '''# XM6実入力による混在文字とカーソルの確認（2026-11-30）

全角漢字・半角カナ・英数字を同じ行に含む複数行テキストをXM6上で新規に実入力し、
カーソル表示・左右上下移動・1文字削除・改行が正常に動作することを確認した。
保存・再読み込み後も文字化けや欠落はなかった。今回の検証では追加の不具合を認めず、
ソース・バイナリ・設定は変更していない。

## 環境と実入力

XM6 TypeG 3.38 / EXPERT / MC68000 10MHz / RAM 12MiB / Human68k 3.02 / WindrvXM。
ASK68K 3.02とXM6のソフトウェアキーボードを使用した。
Vimはカーソル制御修正済みの既存配布版で、プロジェクトと共有先のSHA256は両方とも
`28376e4927d5dff1790288fbc02603a605f860841e6195ca2e2fa5f89c69d256`。

まだ存在しない `A:\\MIXCUR\\OUT.TXT` を開き、次の2行を入力した。

```text
日本語a1ｶﾅ
ｶﾅb2漢字
```

Human68kで `MX` とキー入力してMX.BATを実行した。内容は次のとおり。

```bat
CD A:\\MIXCUR
A:\\VIM.X -w A:\\MIXCUR\\KEYS.LOG A:\\MIXCUR\\OUT.TXT
```

`-w` は実際にVimへ届いたキーの出力記録のみで、入力の再生ではない。
起動スクリプト・vimrc・検証用マッピング・表示設定の回避策は追加していない。
完成済みの本文ファイル、貼り付け、feedkeys、入力ログの再生は使用していない。
ホストの期待値は保存結果の比較専用であり、ゲストへ本文を書き込んでいない。

- `i`からF1でASKを有効にし、NIHONGOを入力。Spaceで「日本語」に変換しXF5で確定。
- F1でASKを閉じて `a1` を入力。再びF1でKANAを入力し、
  Ctrl+XF3で「カナ」、Ctrl+XF4で「ｶﾅ」に変換してXF5で確定した。
  Ctrlショートカットは未確定の読みを変換するものなので、読みを入力してから実行した。
- ASKを閉じてReturnで改行。2行目も同じ操作で「ｶﾅ」、ASKを閉じて `b2`、
  ASKでKANJI・Space・XF5により「漢字」を入力。ASKを閉じ、Escで通常モードへ戻った。

ASK設定の写しはVIMJPN.ASK。画面の未確定読み・変換候補も保存した。
KEYS.LOGはFEPによる変換後の実際のCP932文字と編集キーを記録する。
FEPが処理したF1や変換キー自体はVimへ届かない。

## カーソル表示と移動

2行目で `0lllllhkj` を実行し、右下の行・桁表示を順に確認した。

| 操作後 | 行・表示桁 | 文字 |
|---|---|---|
| 0 | 2,1 | ｶ |
| l | 2,2 | ﾅ |
| l | 2,3 | b |
| l | 2,4 | 2 |
| l | 2,5 | 漢 |
| l | 2,7 | 字 |
| h | 2,5 | 漢 |
| k | 1,5 | 語 |
| j | 2,5 | 漢 |

半角カナと英数字は1桁、全角漢字は2桁単位で移動し、漢字の後続バイトへ停止しない。
入力中、改行直後、通常モード復帰時も入力位置へカーソルが追従した。

移動後の単発撮影は消灯側が続いたため、入力せずに約120msの待ちと画面取得を繰り返した。
全角文字・数字・半角カナのそれぞれで同じ位置の点灯と消灯を確認した。
継続的な非表示ではなく通常のハードウェア点滅であり、追加修正は不要だった。
全角文字上では先頭の半角セルに白いハードウェアカーソルが表示される。
`move-*-blink-0..3.jpg`は各位置で連続取得した元画面。

![全角文字「本」の先頭セルで点灯](xm6-mixed-move-wide-blink-1.jpg)
![数字「2」で点灯](xm6-mixed-move-digit-blink-1.jpg)
![半角カナ「ｶ」で点灯](xm6-mixed-move-kana-blink-1.jpg)

## 削除・改行・保存・再読み込み

各段階で既定設定の `:w` を実行し、共有先OUT.TXTをホストで読み取り、
CP932で厳密にデコードした本文とCRLFを含む全バイト列を照合した。

| 記録 | 実操作と結果 | バイト数 |
|---|---|---|
| 01-input | 実入力した上記2行 | 22 |
| 02-delete-wide | 漢の上でx → 2行目「ｶﾅb2字」 | 20 |
| 03-delete-kana | 0・l・x → 2行目「ｶb2字」 | 19 |
| 04-delete-ascii | bの上でx → 2行目「ｶ2字」 | 18 |
| 05-split-kana | 2の上でi・Return・Esc → 2行目「ｶ」、3行目「2字」 | 20 |
| 06-split-wide | gg・l×3・i・Return・Esc → 「日本語」と「a1ｶﾅ」の間で分割 | 22 |
| 07-reopened | :eで再読み込み後に:w、06と全バイト一致 | 22 |

英字削除の前に `l`・`h` も追加して、数字への移動と英字への戻りを確認した。
最終状態は次の4行である。

```text
日本語
a1ｶﾅ
ｶ
2字
```

再読み込み前に2行目で `ll` を実行し、半角カナ上の2,3位置でも点滅を確認した。
`:e`・`:w` 後の画面と、Vimのgetline()で取得した4行も一致した。
最終保存SHA256は `628ebb5019aefa90012c72821d70294b8bd7d260ce8e8c99237f70ea26187614`。
`:q`で終了し、Human68kのプロンプトへ正常復帰した。

![半角カナの直後へ改行](xm6-mixed-split-kana-insert.jpg)
![全角文字の直後へ改行](xm6-mixed-split-wide-insert.jpg)
![再読み込み後の再保存](xm6-mixed-reopened-saved.jpg)

## 保存した根拠と検証範囲

- 01～07のtxtはその時点の保存ファイルの写し。jsonに長さ・SHA256・全16進バイトを保存。
- KEYS.LOGとkeys-readable.txtに実入力・移動・削除・改行・保存・再読み込み・終了の記録。
- STATE.EXは全操作の後、手入力の `:so s` で一度だけ実行した状態採取コマンドの写し。
  getline、カーソル位置、オプション、エラーを読むだけで、本文や設定・マッピングを変更しない。
  STATE.LOGはjson_encode()が出力したUTF-8の原本、state.jsonはその整形版。
- 最終状態はencoding=cp932、fileformat=dos、term=x68k、modified=0、error/warningとも空。
  t_vi/t_veも非表示/表示の正しい並びで記録されている。
- results.jsonに照合結果と目視確認の画面名、manifest.jsonに証拠ファイルのハッシュを保存。
  verify.pyは保存済みの証拠を再照合するだけで、XM6の目視検証を代行するものではない。
- 今回は同じ配布バイナリを使ったXM6の追加確認。ビルド・make check・上流全323ファイルの
  make testは再実行していない。前回make checkの23成功とは区別する。
- 今回確認した短い2～4行と上記操作を対象とする。長い行の折り返しや全ての文字種・操作を
  網羅する検証ではない。
'''
(out / 'README.md').write_text(doc, encoding='utf-8')
for p, extra in [
    (project / 'README.md', '\n混在する日本語の実入力でも、カーソル表示・移動・削除・改行・保存・再読み込みをXM6で確認しました。[今回の検証記録](tests/cursor-visibility/mixed-input/README.md)を参照してください。\n'),
    (project / 'tests/cursor-visibility/README.md', '\n## 混在する日本語の実入力による追加確認\n\n全角文字・半角カナ・英数字を含む2行をXM6で実入力し、文字単位の移動と削除、境界での改行、保存・再読み込みを確認しました。移動後の点灯・消灯を連続撮影して通常の点滅を確認しています。[操作・保存結果・画面](mixed-input/README.md)を参照してください。追加のソース修正はありません。\n'),
]:
    old = p.read_text(encoding='utf-8')
    if extra.strip() not in old:
        p.write_text(old + extra, encoding='utf-8')
shutil.copy2(Path.cwd() / 'mixed_cursor_verify.py', out / 'verify.py')
manifest = {p.name: sha(p) for p in sorted(out.iterdir()) if p.is_file() and p.name != 'manifest.json'}
(out / 'manifest.json').write_text(json.dumps(manifest, indent=2) + '\n', encoding='utf-8')
print(f'PASS: seven saved stages, final native buffer, {len(keys)} key bytes, {len(screens)} screenshots; binary unchanged')
