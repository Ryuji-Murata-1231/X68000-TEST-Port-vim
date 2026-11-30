from pathlib import Path
import hashlib
import json
import shutil

project = Path('E:/X68_DEV/projects/vim')
shared = Path('E:/X68_DEV/shared')
out = project / 'tests/japanese'
stage = Path(__file__).parent
results = {}
for name, expected in [('JPSAVE.TXT', '日本語\r\n'), ('JPEDIT.TXT', '本語\r\n')]:
    data = (shared / name).read_bytes()
    assert data == expected.encode('cp932'), (name, data.hex())
    shutil.copy2(shared / name, out / name)
    results[name] = dict(text=data.decode('cp932'), hex=data.hex(), bytes=len(data), sha256=hashlib.sha256(data).hexdigest())
state = (shared / 'JPSTATE.LOG').read_bytes()
assert state == b'\ncp932\n', repr(state)
shutil.copy2(shared / 'JPSTATE.LOG', out / 'JPSTATE.LOG')
shutil.copy2(shared / 'J.BAT', out / 'J.BAT')
for image in stage.glob('xm6-japanese-*.jpg'):
    shutil.copy2(image, out / image.name)
shutil.copy2(shared / 'ASK/VIMJPN.ASK', out / 'VIMJPN.ASK')
shutil.copy2(shared / 'CONFIG.SYS', out / 'CONFIG-after.SYS')
script = (out / 'JPNTEST.EX').read_bytes()
(out / 'JPNTEST-replay.EX').write_bytes(b'set nocompatible\r\n' + script)
binary = (shared / 'vim.x').read_bytes()
assert binary == (project / 'vim.x').read_bytes()
record = dict(date='2026-11-30', timezone='Asia/Tokyo', emulator='XM6 TypeG 3.38', machine='EXPERT / 10 MHz / 12 MB', os='Human68k 3.02', ime='ASK68K 3.02', vim='9.2.1428', vim_sha256=hashlib.sha256(binary).hexdigest(), results=results, v_errmsg='', encoding='cp932', reopen_display_confirmed=True, returned_to_prompt=True, input_method='XM6 software keyboard; ASK68K roman input nihongo, Space, XF5, F1 off', editing='Normal mode 0x deletes the entire first double-byte character', script_note='Original -u NONE used compatible mode: mappings produced literal <CR>; removed those 4 characters with Backspace and pressed Return manually for each command. Replay script adds set nocompatible.')
(out / 'results.json').write_text(json.dumps(record, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')

report = r'''# XM6 での日本語入力・編集・保存確認

確認日: 2026-11-30（日本時間）。結果: 以下の短い CP932 テキストについて、かな漢字変換による実入力、漢字1文字の削除、保存、再読み込みに成功しました。Vim 本体の変更・再ビルドは不要でした。

## 確認条件

- XM6 TypeG 3.38 / EXPERT / 10 MHz / RAM 12 MB / Human68k 3.02。
- WindrvXM の A: は E:\X68_DEV\shared。プロジェクトと共有先の vim.x は同一バイナリ。
- Vim 9.2.1428、encoding=cp932、fileformat=dos。
- 既存の ASK68K.SYS 3.02 と、SX-WINDOW 配布物の X68K.DIC を使用。
- XM6 内蔵ソフトウェアキーボードをクリックして入力。日本語本文の貼り付け、キースクリプト、日本語を挿入する Vim script は使用していません。

## 日本語入力の確認

1. Human68k から J.BAT で Vim を起動。JPNTEST.EX が空バッファを Insert モードにします。
2. F1 で ASK68K を有効にし、N I H O N G O を入力。「にほんご」を確認。
3. Space で「日本語」に変換し、XF5 で確定。F1 で ASK68K を無効にします。
4. Vim の先頭行に「日本語」が表示されることを確認。Esc で Normal モードへ移ります。
5. :write! A:\JPSAVE.TXT を実行。1 line, 8 bytes written を確認。

![日本語入力・保存](xm6-japanese-saved.jpg)

## 日本語編集・再保存・再読み込みの確認

1. Normal モードで 0、x を入力。「日」の2バイト全体が1文字として削除され、「本語」になります。
2. :write! A:\JPEDIT.TXT を実行。1 line, 6 bytes written を確認。
3. :edit! A:\JPEDIT.TXT でファイルを開き直し、「本語」が正しく表示されることを確認。
4. :qa! で終了し、Human68k の A:\> に復帰。VimLeavePre で記録した v:errmsg は空、encoding は cp932 でした。

![保存後の再読み込み](xm6-japanese-reopened.jpg)

ホスト側で保存バイト列も照合しました。どちらも CP932 と CRLF の期待値に完全一致しました。

| ファイル | 内容（末尾 CRLF） | 実測バイト列 |
|---|---|---|
| JPSAVE.TXT | 日本語 | 93 FA 96 7B 8C EA 0D 0A |
| JPEDIT.TXT | 本語 | 96 7B 8C EA 0D 0A |

生の保存ファイル、JPSTATE.LOG、ハッシュを含む results.json、画面3枚をこのディレクトリに保存しています。

## 日本語入力環境の追加

起動時の CONFIG.SYS には ASK68K の記述がありませんでした。既存の SYS\ASK68K.SYS を利用し、次の行を追加して XM6 をリセットしました。

~~~text
DEVICE = A:\SYS\ASK68K.SYS /DA:\DIC\X68K.DIC /EA:\ASK\VIMJPN.ASK
~~~

- 元の CONFIG.SYS は CONFIG-before.SYS、現在の設定は CONFIG-after.SYS として保管。
- ASK\ENV1.ASK を複製した ASK\VIMJPN.ASK を使用。変更は BEGIN=F1 / END=F1 の2項目のみです。
- F1: 日本語入力オン／オフ、Space: 変換、XF5: 確定。ローマ字入力です。Vim の操作キーを使う前に F1 で日本語入力をオフにします。
- この設定では F1 は ASK68K が使います。Vim のヘルプは :help で開けます。
- 辞書は [レトロPC財団のシャープ配布ページ](http://retropc.net/x68000/software/sharp/sxwindow/) の [SXWIN315.LZH](http://retropc.net/x68000/software/sharp/sxwindow/SXWIN315.LZH) から取得。取得元と SHA256 は dictionary-source.json に記録。展開した許諾条件.txt と辞書は共有先 DIC に保存しました。

日本語入力環境は確認後も有効のままです。通常は A: で VIM -u NONE -i NONE -n TEST.TXT を起動し、i、F1、ローマ字、Space、XF5、F1、Esc、:w の順に操作できます。

## 検証用マッピングについて

JPNTEST.EX は保存・再読み込みコマンドの入力を短縮するため、s / p / r / q にそれぞれ :write! / :write! / :edit! / :qa! を割り当てています。日本語本文を生成する処理はありません。

実際の試験では -u NONE の compatible モードのため、マッピング末尾の <CR> が4文字のまま入力されました。各回 Backspace を4回押してその文字列を除き、Return で上記コマンドを実行しました。これは検証スクリプトの設定不足です。実際に使った JPNTEST.EX を保持し、再現を簡単にする JPNTEST-replay.EX には先頭に set nocompatible を追加しています。再試験時はこれを共有先 JPNTEST.EX にコピーして J.BAT を実行してください。通常起動にはこれらのマッピングはありません。

この確認は上記の短いテキストと ASK68K の構成について行いました。UTF-8 表示、多様な日本語 IME、長文変換、実機での検証は含みません。
'''
(out / 'README.md').write_text(report, encoding='utf-8')
readme = project / 'README.md'
text = readme.read_text(encoding='utf-8')
needle = '## 日本語と改行\n'
addition = '\nXM6 と ASK68K 3.02 で「日本語」をローマ字入力・漢字変換して保存し、漢字1文字の削除・再保存・再読み込みまで確認しました。日本語入力環境の設定、キー操作、保存バイト列、画面は [日本語入力試験記録](tests/japanese/README.md) を参照してください。\n'
if 'tests/japanese/README.md' not in text:
    readme.write_text(text.replace(needle, needle + addition), encoding='utf-8')
xm6 = project / 'tests/XM6.md'
text = xm6.read_text(encoding='utf-8')
text = text.replace('物理 X68000 本体、かな漢字変換ドライバ、独自ファンクションキー割り当て、特殊画面モードの確認は行っていません。', 'この基本試験では、物理 X68000 本体、かな漢字変換ドライバ、独自ファンクションキー割り当て、特殊画面モードの確認は行っていませんでした。かな漢字変換ドライバは下記の追加試験で確認しました。')
if '## 日本語入力・編集・保存の追加確認' not in text:
    text += '\n## 日本語入力・編集・保存の追加確認\n\n2026-11-30、ASK68K 3.02 を有効にして追加確認しました。「にほんご」をローマ字入力し「日本語」に変換・確定、保存、Normal モードの 0x による「日」の削除、再保存、再読み込みに成功しました。CP932 の保存バイト列も一致しました。設定変更、実測データ、画面は [詳細記録](japanese/README.md) と [results.json](japanese/results.json) を参照してください。\n'
xm6.write_text(text, encoding='utf-8')
print(json.dumps(record, ensure_ascii=False, indent=2))
