# GitHub Actionsでのビルドと移植確認

[X68000 build and check](https://github.com/Ryuji-Murata-1231/X68000-TEST-Port-vim/actions/workflows/x68k.yml)は、
mainおよびcodex/**へのpush、Pull Request、Actions画面からの手動実行で動作します。
定義は[.github/workflows/x68k.yml](.github/workflows/x68k.yml)です。

## 自動検証の範囲

Windows 2025ランナーにMSYS2/MINGW64、Make、Python、ホスト用GCCを導入し、空の作業領域で次を実行します。

1. elf2x68k公式MinGW64版20261024を取得し、固定SHA256を照合する。
2. `bootstrap_sources.py`でvendor/のソースアーカイブのSHA256を照合・展開する。
3. `make -j4`でMC68000/Newlib用vim.x、補助ツール、ランタイムを作成する。
4. `make check`で専用run68xをソースからビルドし、生成したvim.xの移植確認24項目を実行する。

配布済みdist/の実行ファイルは検証に使いません。ソースの版はvendor/SOURCES.json、
クロスツールチェーンの版・SHA256はワークフローで固定しています。MSYS2のパッケージは
実行時点の更新版を使います。使用するActionsはコミットSHAで固定しています。
ソースやツールの導入、ビルド、検査のいずれかが失敗するとジョブも失敗します。

Human68kのパス長制限を考慮し、ランナーの一時領域に短いX68_DEV構成を作ります。
既存スクリプトが参照するtools/msys64はセットアップしたMSYS2へのジャンクションです。
Windows固有のドライブ割り当てとMinGW版Pythonを使用する起動確認も省略しません。

初回のクリーンビルドで、prepare_iconv.pyがlibiconvのlib/だけを直接ビルドし、
libcharset由来のlocalcharset.hを生成・配置する上位ターゲットを省略していたことが
分かりました。先に公式の`make lib/localcharset.h`を実行するよう修正しています。
また、run68xの日本語コメントを含むパッチ出力にUTF-8を明示しました。CIでもPythonの
UTF-8モードを指定し、ホストの既定文字コードに依存しないようにしています。

成功時は今回生成したresults.json（項目数・バイナリSHA256・上流版）、実行ファイル、
デバッグELF、マップ、ログをActionsのArtifactから取得できます。失敗時も生成済みのログと
tests/work/を保存します。保存期間は14日です。既存のReleaseやshared/への配置は行いません。

## 手動検証として残すもの

XM6の起動・操作はCIで実行しません。ROM、Human68k、ASK68K等もランナーには配置しません。
run68xでの成功だけでは、XM6上の実画面、IOCS、IME、実キー入力の動作を保証できません。
リリース前には従来どおりXM6で、通常起動・ヘルプ操作、日本語の実入力、全角文字・半角カナ・
英数字の混在編集、カーソル表示と矢印キー、Backspace、検索置換・Undo・Redo、
保存・再読み込みを確認し、結果をtests/に残してください。

`make test`による上流テストスイート全体も、このワークフローの対象には含みません。
CIが実行するのは`make`と`make check`です。上流全体の実行結果と仕様による除外理由は、
既存のREADME.mdおよびtests/の記録を参照してください。
