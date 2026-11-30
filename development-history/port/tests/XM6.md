# XM6 / Human68k 動作確認

確認日: 2026-11-30（日本時間）。XM6 TypeG 3.38、EXPERT、10 MHz、メイン RAM 12 MB、Human68k 3.02、WindrvXM の A: 共有ドライブで実行しました。

## 結果

- 共有ドライブ上の vim.x が Human68k のローダから起動することを確認しました。
- テキスト画面で 2 行を表示し、保存した VIMTEST.TXT が次の CRLF のバイト列と一致しました。

~~~text
X68000 Vim smoke test
Newlib / Human68k
~~~

- キースクリプト終了後、Human68k のプロンプトへ復帰しました。
- 次にキースクリプトを使用せず起動し、XM6 のソフトウェアキーボードで i、a、Esc を入力しました。
- i によって画面に -- INSERT -- が表示され、a が先頭に挿入されました。
- InsertLeave の検証用 autocmd で 1 行目を保存し終了しました。KEYTEST.TXT の内容は aX68000 Vim smoke test と一致しました。
- 終了後、Human68k のプロンプトへ復帰しました。

保存された証拠データは tests/xm6/display-output.txt と tests/xm6/keyboard-output.txt です。検証用初期化は tests/xm6/KINIT.EX、表示用キー列は tests/xm6/VKEYS を参照してください。

## 環境について発見・変更したこと

ルート README では 12 MB 構成と記載されていましたが、実際の XM6 設定画面では 2 MB でした。この状態では約 3 MB の Vim 本体をロードできませんでした。XM6 のメイン RAM を 12 MB に設定し、リセット後に上記を確認しました。ROM、ディスク、起動バッチの既存内容は変更していません。

XM6 の通常の自動キー送信は一部の文字を取りこぼすため、内蔵ソフトウェアキーボードで実入力経路を確認しました。物理 X68000 本体、かな漢字変換ドライバ、独自ファンクションキー割り当て、特殊画面モードの確認は行っていません。
