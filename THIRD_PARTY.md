# ライセンスと対応ソース

| 構成要素 | ライセンスファイル | 対応ソース |
|---|---|---|
| Vim本体・ランタイム・本移植 | VIM-LICENSE、vendorのVim LICENSEとruntime/doc/uganda.txt | vendor/vim-source.tar.gz、prepare.py、os_x68k.c/h、runtime/、patches/ |
| GNU libiconv 1.19.1 | licenses/libiconv-COPYING.LIB | vendor/libiconv-1.19.1.tar.gz、prepare_iconv.py |
| LibXDiffを使うdiff.x | Vimソース内src/xdiffの各ヘッダー | vendor/vim-source.tar.gz、diff_x68k.c、prepare_diff.py、patches/diff-x68k.patch |
| 専用run68.exe | tools/run68-LICENCE | vendor/run68x-source.tar.gz、prepare_run68.py、tools/run68-compat.patch |

vendor/SOURCES.jsonに取得元、固定コミット、アーカイブのハッシュを記録しています。
各ソフトウェアの許諾条件は上記原文に従います。実行用パッケージとライブラリ差し替えの方法は
REPOSITORY.mdを参照してください。Vimの対応オブジェクトはdist/vim-relink-objects.zipです。
