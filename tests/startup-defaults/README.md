# 引数なし通常起動のE1187修正

確認日: 2026-11-30（日本時間）。Human68kで `vim` だけを入力した場合のE1187を修正し、再ビルド・共有先配置・XM6での通常起動を確認した。

## 原因

E1187は `Failed to source defaults.vim`。上流main.cはユーザーvimrcが見つからない通常起動時に `$VIMRUNTIME/defaults.vim` を読み込む。

この移植ではコンパイル時のdefault_vim_dir/default_vimruntime_dirが空で、実行ファイルから探索するUSE_EXE_NAME経路も有効になっていなかった。Human68kのAUTOEXEC.BATにもVIM/VIMRUNTIMEの設定がないため、`A:\VIM\defaults.vim` が実際に存在しても見つからなかった。OSの実装不能な制約ではなく、移植側の通常起動の探索処理不足である。

従来の編集試験は `-u NONE` によりdefaults.vimを読み込まない経路を使っていた。今回、`-u`なしで通常初期化を通す回帰テストを追加した。`-c`でも上流main.cのhas_dash_c_argによってdefaults.vimの読み込みを回避するため、再現・回帰テストでは `-c` も使わない。

![修正前のE1187](xm6-e1187-before-error.jpg)

## 修正内容

- os_x68k.cの `mch_early_init()` にランタイム探索を実装。オプションが環境変数を展開する前に、Human68kのPSPのexe_pathから実際の実行ファイルの配置を取得する。現在ディレクトリには依存しない。
- VIMとVIMRUNTIMEがともに未設定または空の場合、実行ファイルの隣の `VIM`、`runtime`、実行ファイルと同じディレクトリの順に、読み取り可能なdefaults.vimがあるか確認する。見つかった場合だけ、そのディレクトリをVIM/VIMRUNTIMEへ設定する。
- 明示されたVIMまたはVIMRUNTIMEは上書きしない。指定先が誤っている場合も、隣のランタイムへ勝手に切り替えてエラーを隠す処理にはしない。
- `make deploy` の依存にdeploy-runtimeを追加し、vim.xと一緒に共有先VIMディレクトリへ公式ランタイムと移植用差分を配置する。
- defaults.vimの読み込み処理そのもの、公式defaults.vimの内容、ユーザーのAUTOEXEC.BATは変更しない。

通常利用では追加のSETコマンドや起動オプションは不要。`make deploy` 後、Human68kで `vim` または `vim TEST.TXT` と入力する。手動配置ではvim.xとランタイムのVIMディレクトリを一緒に配置する。実行ファイルだけをコピーした場合や明示した環境変数の指定先がない場合まで、エラーを抑制する変更ではない。

修正前SHA256: `93de591254edf4f6cd32637cb914569b099a2b49b2af7a618985fbeaefb4843d`（before.xとして保管）。

修正後SHA256: `a2693e13450441c6dd1b07550a90b2d2ac0ac7c29cedc050365e98bc06567a85`。プロジェクトと共有先のvim.xが一致。

## 自動回帰テスト

`tests/startup_check.py` をmake checkへ追加。実ターゲットバイナリをrun68xで起動し、`-u` / `-c` / `--cmd` / `-S` を使わずに初期化を通す。起動後の診断と終了にのみ `-s KEYS` を使い、v:errmsg、環境変数、compatible、defaults.vimの実設定、filetype初期化、診断マーカーを保存する。ホスト版Vimは使用しない。作業ディレクトリを実行ファイルのある場所とは別にして、PSPによる配置取得も検査する。

| 条件 | 期待・結果 |
|---|---|
| 修正前・環境変数なし・隣に公式VIMランタイムあり | E1187を再現、VIM/VIMRUNTIME空、compatible=1 |
| 修正後・環境変数なし・隣に公式VIMランタイムあり | エラー空、compatible=0、scrolloff=5、ttimeoutlen=100、filetype初期化済み |
| runtimeディレクトリ配置 | そのdefaults.vimのマーカーを確認 |
| defaults.vimを実行ファイルと同じ場所に配置 | そのdefaults.vimのマーカーを確認 |
| VIMを明示 | 隣のVIMより明示先のマーカーを確認 |
| VIMRUNTIMEを明示 | 隣のVIMより明示先のマーカーを確認 |
| 不在のVIMRUNTIMEを明示 | 意図したE1187を確認し、指定を維持する負の試験に成功 |

`make check` 終了コード0、全20項目成功。既定backupextの回帰試験も含む。before-startup.json / after-startup.json、各console、生ログcheck.log、check-results.jsonに保存。build.logとdeploy.logにビルド・配置記録を保存した。

## XM6での引数なし実入力

XM6 TypeG 3.38、EXPERT、10MHz、RAM 12MiB、Human68k 3.02、WindrvXM A:共有ドライブ。

1. 修正前の画面で `A:\>vim` とE1187を確認・記録。
2. 修正版を配置し、Human68kのプロンプトへソフトウェアキーボードで `v`、`i`、`m`、Returnを入力。ファイル名もオプションもバッチも使わない。
3. E1187やエラーの続行要求なしで通常の開始画面へ到達。修正前の「Running in Vi compatible mode」の表示もなくなった。
4. 通常の `:scriptnames` を入力。`A:\VIM\defaults.vim`、filetype.vim、ftplugin.vim、indent.vim、syntax/syntax.vim、syntax/synload.vim、syntax/syncolor.vimの読み込みを画面で確認。
5. 通常の `:h`（helpの短縮）でヘルプを表示し、`:q` でヘルプを閉じ、さらに `:q` でHuman68kへ正常復帰。

ヘルプの追加確認では、初回表示まで数分かかり、`'redrawtime' exceeded, syntax highlighting disabled` が表示された。本文は表示されたが、ヘルプの構文強調の処理性能は未解決として記録する。E1187の再発ではない。今回、構文強調を無効にする設定変更でこの警告を隠すことはしていない。

![vimだけを実入力](xm6-e1187-plain-command.jpg)
![修正後の通常起動](xm6-e1187-started.jpg)
![defaults.vimなどの読み込み](xm6-e1187-scriptnames.jpg)
![ヘルプ表示](xm6-e1187-help.jpg)
![正常終了](xm6-e1187-finished.jpg)

今回、全323ファイルのmake testや日本語実入力の一連の再試験は行っていない。過去の全件結果・日本語試験のハッシュは、その試験時のバイナリの記録として保持する。

## 後続のヘルプ性能修正

上記の初回数分・構文強調時間超過は、この記録の旧バイナリでの結果です。
後続の配布版ではヘルプ定義・CP932走査・再描画計時を修正しました。
通常設定でのXM6再確認、変更した計時の意味、関連上流テストは
[ヘルプ性能の調査記録](../help-performance/README.md)を参照してください。
