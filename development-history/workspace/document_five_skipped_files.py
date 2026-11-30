from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/FIXES.md');p.write_text(p.read_text()+'''

## 元の162ファイルのうちファイル単位でSKIPとなった5件

| ファイル | 今回実行しない条件・理由 |
|---|---|
| test_signals.vim | UnixのkillとPOSIXシグナル、SIGWINCH等を要求する。標準Human68k/Newlibには同じAPIがない。 |
| test_termcodes.vim | 上流がUnix端末を要求し、xtermのマウス・端末応答・tput・PTYによる画面検査を含む。Human68kのIOCS端末とは仕様が異なる。 |
| test_selectmode.vim | 上流ファイル全体にCheckUnixがあり、xterm2/SGR等の端末マウス入力を含むため、その条件でSKIP。Selectモードの編集機能自体が未実装という意味ではない。 |
| test_xdg.vim | UnixのXDG設定・runtime探索規則、GUI起動を前提とする。Human68k版は文書化したHOME/_vimrcと明示VIMRUNTIMEを使う。 |
| test_plugin_glvs.vim | 全ケースがGetLatestVimScriptsのHTTPダウンロード・自動導入を検査する。現行Newlib構成にはTCP/socketとネイティブHTTPクライアントがない。PowerShell構成も存在しない。 |

GLVSでは圧縮展開コマンドの未導入判定が先に働くケースもある。
それらの生のSKIP理由もcases.csvに保存した。gzip/bzip2/xzの展開処理そのものを
X68000で実装不可能とは判定していない。それだけを追加しても、HTTPを前提とする
この一連の試験は実行できない。上流のプラットフォーム条件、未導入ツール、
OSに対応APIがない事項を混同しない。
''')
