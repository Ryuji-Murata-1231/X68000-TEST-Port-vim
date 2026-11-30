from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/shell.c';s=p.read_text().replace('#include <string.h>', '#include <string.h>\n#include <unistd.h>');s=s.replace('    return fclose(f) ? 3 : 0;', '    if (fclose(f)) return 3;\n    if (argc>2 && !strcmp(argv[2],"changedir")) return chdir("childdir") ? 4 : 0;\n    return 0;');p.write_text(s)
p=r/'tests/check.py';s=p.read_text();a="call assert_equal(\"CAP_OUT\\nCAP_ERR\\n\",substitute(captured,\"\\r\",\"\",'g'))";assert a in s
s=s.replace(a,a+"\ncall mkdir('childdir', 'p')\nlet parent_cwd=getcwd()\ncall system('changedir')\ncall assert_equal(0,v:shell_error)\ncall assert_equal(parent_cwd,getcwd())\ncall assert_true(filereadable('shell.ok'))",1);p.write_text(s)
p=r/'tests/FIXES.md';s=p.read_text().replace('子 Vim に毎回最新バイナリを配置。','全件実行開始時のバイナリを固定し、子 Vim にも同じものを配置。')
s+='''

## 再実行で判明した入力・計時・メモリの修正

- `ui.c` の `inchar_loop()` は有限待ち時間から経過時間を引く。IOCS の10 ms単位の時計では、最初のコールバックの前に残りが負になり、0 ms のポーリングまで無期限待ちになっていた。有限待ちの残りは0へ丸める。実行中ゲストのスタックと73634行で止まった辞書バッファを読み取って特定し、修正後は `Test_spelldump` が完了した。`make check` に2000回の `getchar(0)` を追加し、現在は17項目。
- 自動 NFA は見積もりだけで5 MiB以上を確保していた。最初の作業領域を必要に応じて増やし、巨大な自動選択パターンは既存のBTフォールバックへ戻す。明示したNFAエンジンの要求を成功へ偽装しない。
- `system()` の入力を省略した場合は子へNULを接続する。明示入力や対話的シェルのCONは別に扱う。フィルタも同じDOSハンドルの入出力・標準エラー捕捉を使用する。
- COMMAND.X のパイプ子終了時に run68x の ALLCLOSE が標準ハンドルまで閉じていた。ALLCLOSE は5以上、EXEC終了時にその子の0〜4の複製も解放し、親の表を復元する。`printf | xxd` の実出力を確認した。
- DOS_CHGDRV の成功値を選択ドライブ番号から使用可能ドライブ数へ修正した。Newlib の chdir が成功を誤認していたためで、OSの制約ではない。
- 初期環境はホストのPopen環境変数ではなく run68x のINIから設定する。実行ごとにエミュレータを複製し、VIMRUNTIME/VIM/HOME/TEMPを開始前に渡す。オプションの既定値も正しく展開される。
- オプションテスト生成物の読書きをバイト列にし、spelllangエラー値内の意図的なCRをLFへ変換しない。

## UTF-8リテラル・作業ディレクトリ・検索パターン

- elf2x68k GCCの既定実行文字集合では、`drawline.c` のUTF-8省略記号がCP932の81 63にコンパイルされていた。逆アセンブルの即値81/63でも確認した。Vim本体はUTF-8を仮定するため `-finput-charset=UTF-8 -fexec-charset=UTF-8` を明示し、全オブジェクトを再構築する。Makefileの変更も再構築依存へ含めた。実行時の既定encodingは引き続きcp932。
- Human68kの同期EXECは作業ディレクトリをOS内で共有する。子の `:cd Xrcdir` の後、親の相対ファイルが別の場所を参照していた。シェル呼出しの前に保存し、EXEC後に復元する。小さなC子がchdirした後も親のgetcwdと相対ファイルが保たれる回帰チェックを追加した。
- `mch_expandpath()` が全バックスラッシュを区切りへ変換し、ヘルプ検索の `*.\\(txt\\|??x\\)` のエスケープまで壊していた。パス区切りとして使われるものだけ変換し、複数バイト文字も飛び越す。
- 上流テストの論理画面を80列24行に固定する。実機用の96列31行という既定値を暗黙にテストへ持ち込まない。製品の既定画面は変更しない。

## 候補検索と12 MiBでの同等検証

スペル候補の内容を検証するケースには `timeout:0` を検索方式より前へ指定する。
既定の5秒で探索が打ち切られると、正しい候補順を検証できず `Vim:Interrupt` も発生する。
時間制限オプションそのものを検証する `Test_spellsuggest_timeout` は元のまま実行する。
F2の固定端末コードを前提とする1ケースは、同じ特殊キーのInsertマッピングをUpで実行する。

補完タイムアウトの元ケースは20万個の長い文字列の文字データだけで12 MiBを超える。
元ケースにはこの理由を記録し、6000行と12000行で、短い制限での中断、長い制限で2000候補超、
自動補完での中断という同じ検証を追加する。前段で得た候補リストは後段のデータ生成前に解放する。
大きな補完・自動コマンド等のファイルは関数ごとに新しいプロセスで実行し、途中終了したケースも
失敗・未完了として記録する。上流assertの期待値を得られた値へ置き換えない。
'''
p.write_text(s)
