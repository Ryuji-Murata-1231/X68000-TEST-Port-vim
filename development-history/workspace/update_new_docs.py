from pathlib import Path
r=Path('/e/X68_DEV/projects/vim')
p=r/'README.md';s=p.read_text()
s=s.replace('make | vim.x とデバッグ用 vim.x.elf を生成','make | vim.x、デバッグ用 vim.x.elf、外部差分ツール diff.x を生成')
s=s.replace('make deploy | E:\\X68_DEV\\shared\\vim.x へコピー','make deploy | E:\\X68_DEV\\shared\\vim.x と shared/BIN/diff.x へコピー')
s=s.replace('CP932 で動作を確認した従来の正規表現エンジンを既定にしています（regexpengine=1）。エンジン 2 の CP932 検索は非対応です。','regexpengine=0（自動選択）を使用します。CP932、および常駐量が多い自動コマンド・構文強調パターンは上流の BT エンジンを選択します。明示したエンジン 2 の CP932 検索は非対応です。')
s=s.replace('UTF-8 の内部編集自体は上流機能ですが、Human68k コンソールへの UTF-8→CP932 変換や iconv は実装していません。UTF-8 日本語の画面表示は対象外です。','GNU libiconv 1.19.1 を MC68000/Newlib 向けに静的リンクし、UTF-8/UTF-16/UTF-32 等のファイル変換と iconv() を利用できます。標準コンソールと日本語入力は CP932 を使用します。UTF-8 の全コンソール経路は未検証です。')
s=s.replace('取得コミットと差分: tools/run68-source.json、tools/run68-truncate.patch','取得コミットと差分: tools/run68-source.json、tools/run68-compat.patch')
s=s.replace('Vim 本体と移植コードは Vim ライセンスに従います。VIM-LICENSE と上流 runtime/doc/uganda.txt を参照してください。','Vim 本体と移植コードは Vim ライセンスに従います。VIM-LICENSE と上流 runtime/doc/uganda.txt を参照してください。GNU libiconv と diff.x に使用する LibXDiff は LGPL-2.1-or-later です。LIBICONV.json、licenses/libiconv-COPYING.LIB、patches/diff-x68k.patch、prepare_iconv.py、prepare_diff.py に取得元と再ビルド手順を保存しています。libiconv は build/libiconv/lib/.libs/libiconv.a を差し替えて make -B vim.x で再リンクできます。')
p.write_text(s)
p=r/'PORTING.md';s=p.read_text()
s=s.replace('既定 encoding=cp932、regexpengine=1 です。','既定 encoding=cp932、regexpengine=0 です。自動選択で CP932、および自動コマンド・構文強調の常駐パターンを上流 BT エンジンに振り分け、12 MB 内の使用量を抑えます。明示したエンジン選択は保持します。')
s=s.replace('iconv と UTF-8→コンソール CP932 の表示変換は追加していません。CP932 日本語を使用してください。他の DBCS 文字コードの品質は検証していません。','GNU libiconv 1.19.1 を MC68000/Newlib 用に構築し、変換ライブラリを静的リンクします。CLI の libiconv プログラムは不要なのでビルドせず、ホスト版に処理を代行させません。標準コンソールの日本語は CP932 を使用してください。他の DBCS 文字コードの品質は未検証です。')
s=s.replace('255 バイトを超えるコマンドを拒否します。','実行ファイル名とは別に255バイトを超える引数テールを拒否します。')
s+='''
## 追加互換処理

- Newlib の unsetenv を有効にし、環境変数を空文字にする処理と削除する処理を区別します。子へは空の先頭エントリを除いて Human68k 形式の環境ブロックを渡します。
- fopen にも binary を指定し、redir/system の出力で CRCRLF が発生する二重改行変換を避けます。
- root は DOS_FILES で親エントリを列挙できないため、DOS_CURDIR でドライブを確認してディレクトリとして扱います。通常ディレクトリの末尾区切りも正規化します。
- executable()/exepath() は Human68k のセミコロン区切り PATH と .x/.z を検索し、ディレクトリを実行ファイルとして返しません。
- m68k GCC の soft-float 除算で有限負数÷無限大のゼロの符号が消える問題を C 単体でも再現しました。__divdf3 のリンクラッパでゼロ結果の符号を入力の XOR から保持します。
- diff.x は同じ上流に含まれる LibXDiff を利用する Human68k 実行ファイルです。Vim が使用する normal diff と -a/-b/-w/-Z/-B/-i/--binary を扱います。GNU diff の全 CLI オプションを提供するものではありません。ネイティブの PATH 上へ配置します。
'''
p.write_text(s)
p=r/'tests/FIXES.md';s=p.read_text();s+='''
## 符号・文字コード・常駐量の追加調査

- GNU libiconv 1.19.1 をターゲット用に構築し、blob の UTF-16/UTF-32、readfile/writefile の変換を実装。取得アーカイブの SHA-256 は LIBICONV.json に記録。元ソースは変更しません。
- soft-float の負のゼロは独立した numeric_probe.c でも再現。-1.0/INFINITY が +0.0 になり、sin/tan 自体と printf は -0.0 を保持していました。除算の符号を境界で修正した後、test_float_func の28関数はすべて成功。
- UTF-8 で公式 filetype を有効にすると、大量の NFA プログラムの保持で12 MBを使い切りました。同じ Test_al_file は BT で成功。常駐する自動コマンド・構文強調パターンの自動選択にだけ BT を使い、通常検索は上流の自動選択を保持します。
- swap の列挙自体は正常で、以前疑った回復用パターンの製品修正は行っていません。作業パス変更による相対 swap 保存先の不在と、診断用の残存 swap を分離しました。作業ディレクトリを新規作成し、外部の絶対 swap 保存先を指定すると test_autochdir の5関数と test_buffer の29関数は失敗なしで完了。
- fixtures は Latin-1 の可逆なバイト列として処理し、上流の意図的 CP1251 データを壊しません。旧形式 .in の LF→CRLF は上流 Windows Makefile の事前処理に合わせます。結果の生バイトも保存します。
- OS のファイル名・権限・DOS シェルに合わせる変更は platform-tests.patch に全件保存します。単なる長い作業用名は短縮し、テストの目的そのものが表現不能な名前、Unix inode、12 MB超のデータを必要とするときだけ関数名と理由を残して除外します。
''';p.write_text(s)
shutil=None
import shutil
shutil.copy2('/c/Users/gunda/Documents/ChatGPT/X68000_TEST_vim/numeric_probe.c',r/'tests/numeric_probe.c')
