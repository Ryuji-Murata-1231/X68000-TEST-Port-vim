# 公開資材の構成と利用

## 格納内容

- 直下: 現行のVim移植ソース、生成・ビルド・配置スクリプト、Makefile、設定、ライセンス。
- runtime/、patches/: Human68k向けランタイム差分と上流へのパッチ。
- tests/、logs/: 当初の失敗・調査・修正・再試験の記録、日本語実入力、XM6画面。
- development-history/: 対話中の調査・採取・修正用スクリプトと開発初期版。
- vendor/: 実際に使った版のVim、run68x、GNU libiconvのソースアーカイブとSHA256。
- dist/: 現行実行用ZIP、デバッグELF、専用run68.exe、libiconv差し替え用オブジェクト。

展開済みのbuild/、一時テスト作業ディレクトリt/・work/、キャッシュ、古い生成実行ファイルは
格納していません。PUBLICATION.jsonに除外方針・対象を記録しています。
検証当時の記録にある絶対パス・旧バイナリ名・エミュレータの表示は、そのまま保存しています。
現行配布物の版と試験結果はtests/key-input/README.mdとdist/SHA256SUMSを参照してください。
ローカル環境のOSイメージ・ROM・ASK本体・クロスコンパイラはこのリポジトリに含めません。

## XM6で使う

dist/vim-x68000-9.2.1428.zipをE:\X68_DEV\sharedへ展開すると、vim.x、BIN/、VIM/を配置できます。
既存の同名Vim環境へ適用する場合は、使用中のファイルを保存してVimを終了してから展開します。
Human68kでは `vim` または `vim ファイル名` と入力します。12MB構成とCONFIG.SYSのFILES=64を
前提とします。日本語入力には別途ASK68K等が必要です。
初回ヘルプ表示、構文強調、カーソル表示、矢印キー、Backspaceを修正した版です。

## 再ビルド

elf2x68k Newlib/MSYS2環境をE:\X68_DEVへ導入済みとします。
クロスコンパイラ・Make・Python 3.12以降・Git・Windows用MinGW64 GCCが必要です。
新規の作業環境では、リポジトリをE:\X68_DEV\projects\vimへcloneします。
MSYS2の開発シェルで次を実行します。

```sh
cd /e/X68_DEV/projects/vim
python3 bootstrap_sources.py --check-only
python3 bootstrap_sources.py
make -j6
make check
make run
make deploy
```

bootstrap_sources.pyはvendor/のSHA256を確認して../../sources/へ展開し、libiconvアーカイブを
../../downloads/へコピーします。既存の同名ソースディレクトリがある場合は上書きせず停止します。
既に同じ版のソースが揃っている既存環境では展開を省略できます。
Gitチェックアウトと同梱アーカイブの両方でprepare.py/prepare_run68.pyが版を記録できるよう、
配布時にsource_commit.pyを追加しました。この対応はソースの取得・識別方法のみを変更します。

PowerShellからの実行例は元のREADME.mdを参照してください。上流全体の検証は `make test`。
最新バイナリではmake check全24項目と関連上流テスト、XM6での実キー検証を実行済みです。
過去の全スイートの結果と最新修正版の範囲は各記録で区別しています。

## ライブラリの差し替え

GNU libiconvは静的リンクです。対応ソースをvendor/に収録し、Vimのオブジェクトを
dist/vim-relink-objects.zipに同梱しています。空の作業ディレクトリへ展開して、
同じelf2x68k Newlib ABIで作成した差し替えライブラリと再リンクできます。

```sh
m68k-xelf-gcc -m68000 -Wl,--wrap=__divdf3 -Wl,--gc-sections \
  -o vim-custom.x build/obj/*.o build/obj/xdiff/*.o /path/to/libiconv.a -lm
```

ライセンスはTHIRD_PARTY.md、VIM-LICENSE、licenses/、tools/run68-LICENCEを参照してください。
