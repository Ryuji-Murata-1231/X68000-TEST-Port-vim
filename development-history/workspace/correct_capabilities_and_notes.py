from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'os_x68k.h';s=p.read_text().replace('#undef FEAT_PRINTER','#undef FEAT_FILTERPIPE\n#undef FEAT_PRINTER',1);p.write_text(s)
p=r/'prepare.py';s=p.read_text();needle="f=f.replace('{\"unix\",\\n#ifdef UNIX',"
idx=s.index(needle)
s=s[:idx]+"f=f.replace('#if !defined(USE_SYSTEM) && defined(UNIX)', '#if !defined(USE_SYSTEM) && defined(UNIX) && !defined(X68K)')\n"+s[idx:];p.write_text(s)
p=r/'tests/check.py';s=p.read_text().replace("call assert_equal(0, has('unix'))", "call assert_equal(0, has('unix'))\ncall assert_equal(0, has('fork'))\ncall assert_equal(0, has('filterpipe'))",1);p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text().replace('timer_start(600000,', 'timer_start(g:testname ==# "test_filetype.vim" ? 3600000 : 600000,',1)
# Final status must include successful generation, not a conditional skip.
needle="    print('Upstream option-test generation:',info,flush=True)"
s=s.replace(needle,needle+"\n    if code!=0 or not info['generated']:\n        raise RuntimeError('Target option-test generation failed: '+str(info))",1);p.write_text(s)
p=r/'README.md';s=p.read_text().replace('既定180秒','既定600秒')
s=s.replace('libiconv は build/libiconv/lib/.libs/libiconv.a を差し替えて make -B vim.x で再リンクできます。', '差し替えた libiconv での再リンク例: m68k-xelf-gcc -m68000 -Wl,--wrap=__divdf3 -Wl,--gc-sections -o vim-custom.x build/obj/*.o build/obj/xdiff/*.o /path/to/replacement-libiconv.a -lm。オブジェクトとライブラリの元ソースを保持しています。')
p.write_text(s)
p=r/'tests/FIXES.md'
with p.open('a') as f:f.write('''
## 機能判定・OS 境界・上流初期化の修正

- human68k の登録先が組み込み関数表になっていたため、正しい has() の機能表へ移動し、make check で human68k=1 / unix=0 / fork=0 / filterpipe=0 を検査する。同期 EXEC と一時ファイルのフィルタは実装済み。
- COMMAND.X と DOS EXEC が検索する小文字 path を、現在の Vim の PATH と一致させて渡す。native 起動時には既存 path を PATH へ取り込む。
- system()/systemlist() は一時入出力ファイル名を OS バックエンドへ渡す。DOS_DUP/DUP2 で stdin と stdout/stderr をつなぎ、EXEC 後に必ず復元する。COMMAND.X にない 2>&1 構文を必要としない。小さな C 子プログラムの OUT と ERR、および子 Vim の rand() の出力を捕捉した。
- Newlib の sbrk は拡張方向のみ DOS_SETBLOCK を変更していた。負の増分でも末尾を縮小し、malloc_trim(0) で未使用のヒープを返してから子を起動する。親子 Vim の filetype 読み込みでのメモリ不足を解消。
- Newlib getpid は未実装だった。PSP をプロセス識別子にし、親ブロックをたどって同期親子の生存を調べる。OS 管理領域は IOCS B_LPEEK で読み、無効なチェーンを検査して停止する。
- run68x IOCTRL はハンドル番号だけで CON を返していた。ゲスト CON の属性を OPEN/DUP/EXEC と区別して保持し、リダイレクトしたディスク・NUL を報告する。ホストの NUL をゲスト起動時の CON として使う headless 実行も保持する。
- run68x NAMESTS は指定ドライブも最後に A: で上書きし、カレントドライブには変数の隠蔽があった。両方を修正し、18文字の basename も展開する。ドライブ付き xxd / Vim 呼び出しの失敗は OS の制限に読み替えない。
- /path は Human68k では現在ドライブを補う必要があるため、完全名の判定は drive:/path とする。リンクのない OS に合わせて . / .. を正規化し、同一ファイルの ./ 表記を rename 前に検出して元ファイルを削除しない。
- 巨大画面の確保失敗で TabPageIdxs が NULL になった後の参照を保護。10000列・UTF-8・合成文字6面は画面配列だけで12 MiBを超えるため、元ケースは理由付きで分離し、512列の同じオプション検査も追加する。
- 上流 no_viminfo() は -i NONE の場合に明示的な wviminfo も抑止する。上流用初期化で viminfofile を戻し、対象ディレクトリ内のテスト用保存を有効化する。
- quickfix / listdict は関数ごとに新しいターゲットプロセスで起動し、無関係な Test_ 関数定義を削除して親子の常駐量を減らす。assert と入力は保持し、全関数の開始・完了を集計する。
- 上流の45秒タイマーは MC68000向けに600秒へ変更。filetype の大量判定は進捗イベントごとに監視し、内部タイマーは3600秒。未完了や時間超過は引き続き失敗であり、成功へ置換しない。
- ランタイム GetLatest のデータ名は GetLatestVimScr.dat、TOhtml の出力は .htm を使う。prepare_runtime.py と patches/runtime-x68k.patch に再生成手順と差分を保存。
''')
