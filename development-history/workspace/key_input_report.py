from pathlib import Path
import difflib
import hashlib
import json
import shutil

p=Path('E:/X68_DEV/projects/vim')
o=p/'tests/key-input'
s=Path('E:/X68_DEV/shared/KEYTEST')
sha=lambda f:hashlib.sha256(f.read_bytes()).hexdigest()
binary_hash=sha(p/'vim.x')
assert binary_hash=='4c925d6212b61570157b0c7b2bb912212d3172ccae49df2951f6464a9bee985b'
assert sha(Path('E:/X68_DEV/shared/vim.x'))==binary_hash
check=json.loads((p/'tests/results.json').read_text())
assert check['count']==24 and check['vim_x_sha256']==binary_hash
shutil.copy2(p/'tests/results.json',o/'all-check-results.json')
final=['日本','1ﾅ','ｶﾅb2漢字']
expected=('\r\n'.join(final)+'\r\n').encode('cp932')
assert (s/'EDIT.TXT').read_bytes()==(o/'SAVED.TXT').read_bytes()==expected
state=json.loads((s/'STATE.LOG').read_text(encoding='utf-8'))
assert state['lines']==final and state['encoding']=='cp932' and state['fileformat']=='dos'
assert state['backspace']=='indent,eol,start' and state['compatible']==state['modified']==0
assert state['error']==state['warning']==''
assert (s/'BEFORE.KEY').read_bytes()==(s/'AFTER.KEY').read_bytes()
raw=[int(x,16) for x in (o/'RAWKEYS.LOG').read_text().split()]
assert raw==[27,74,27,85,8,27,83,8,27,86,113],raw
for name in ['STATE.LOG','EDIT.TXT','SECOND.KEY']:
    shutil.copy2(s/name,o/name)
assert (o/'EDIT.KEY').read_bytes()==b'\x1b\x80\xfd5'+b'\x80kr'*4+b'\x80kl\x80kd\x80kui\x80kb'+b'\x80kr'*3+b'\x80kb\x80kl\x80kb\r\x80kb\x80kd\x80ku\r\x1b\x80\xfd5:wx\x80kb\r:q\r'
assert (o/'SECOND.KEY').read_bytes()==b'i'+'かな'.encode('cp932')+b'\x80kb\x80kb\x1b\x80\xfd5:w\r:so s\r:q\r'
for name in ['EDIT.KEY','SECOND.KEY']:
    data=(o/name).read_bytes()
    for code,label in [(b'kr',b'<Right>'),(b'kl',b'<Left>'),(b'ku',b'<Up>'),(b'kd',b'<Down>'),(b'kb',b'<BS>'),(b'\xfd5',b'<K_IGNORE>')]:
        data=data.replace(b'\x80'+code,label)
    text=data.decode('cp932').replace('\x1b','<Esc>').replace('\r','<CR>\n')
    (o/(name+'.txt')).write_text(text+'\n',encoding='utf-8')
screens=sorted(Path.cwd().glob('xm6-keys-*.jpg'))
for shot in screens: shutil.copy2(shot,o/shot.name)
assert len(screens)>=23
rs=json.loads((o/'upstream-attempts.json').read_text(encoding='utf-8'))
tests=[]
for r in rs:
    assert r['exit_code']==0
    end=[e for e in r['events'] if e['event']=='end']
    passed=[e for e in end if not e.get('skipped') and not e.get('errors')]
    skipped=[e for e in end if e.get('skipped')]
    source_skips=[x for e in r['events'] if e['event']=='discovered' for x in e.get('source_skipped',[])]
    assert not any(e.get('errors') for e in end)
    tests.append(dict(file=r['file'],passed=len(passed),test_skipped=len(skipped),source_skipped=source_skips,reasons=[dict(test=e['test'],reason=e['reason']) for e in skipped]))
assert sum(t['passed'] for t in tests)==75
assert sum(t['test_skipped'] for t in tests)==18
(o/'upstream-results.json').write_text(json.dumps(tests,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
report=dict(status='PASS',vim_x_sha256=binary_hash,make_check_count=24,native=dict(lines=final,bytes=len(expected),sha256=hashlib.sha256(expected).hexdigest(),key_table_restored=True,state=state,screenshots=len(screens)),upstream=dict(passed=75,test_skipped=18,file_skipped=1,failed=0,full_suite_rerun=False))
(o/'results.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
diff=''.join(difflib.unified_diff((o/'before-os_x68k.c').read_text().splitlines(True),(p/'os_x68k.c').read_text().splitlines(True),fromfile='before/os_x68k.c',tofile='after/os_x68k.c'))
(o/'os-x68k-change.patch').write_text(diff,encoding='utf-8')
doc='''# カーソルキーとBackspaceの対応（2026-11-30）

Human68k上の上下左右キーをVimの通常・挿入モードで使用できるようにした。
Backspaceは挿入モードで既存の全角文字・半角カナ・英数字と改行を削除でき、
コマンド行でも直前の文字を削除する。通常モードのBackspaceはVim標準の左移動である。
ユーザーのvimrcやマッピングによる回避策は不要。

## 原因と実装

XM6のソフトウェアキーボードを実際に押し、Vimと同じDOS KEYSNS/GETC経路を使う
rawkeys.xでコードを採取した。順序は上・下・左・右・Backspace・Delete・終了用q。
RAWKEYS.LOGが生の16進記録、xm6-keys-raw-codes.jpgが採取画面である。

| キー | 採取した既定コード | Vim実行中のコード |
|---|---|---|
| 上 | ESC J | ESC [ A |
| 下 | ESC U | ESC [ B |
| 左 | 08（Ctrl-H） | ESC [ D |
| 右 | ESC S | ESC [ C |
| Backspace | 08（Ctrl-H） | 変更せず08 |

従来のbuiltin_x68kは矢印をANSIキー列として登録しており、Human68kの入力と不一致だった。
左とBackspaceは同じ08なので、Vimの端末定義だけでは2つのキーを区別できない。

os_x68k.cでDOS FNCKEYの25～28（上・左・右・下）の各6バイトを退避し、
Vim実行中のみ既存の端末定義と一致するANSIキー列を設定する。
キー番号・6バイトの扱いは[run68xの実装](https://github.com/kg68k/run68x/blob/master/src/key.c)
と、使用中のelf2x68kヘッダーdos_inline.hのFNCKEYGT/FNCKEYSTも照合した。
実装差分はos-x68k-change.patch、変更前はbefore-os_x68k.cとbefore-vim.x。

DOS/FEP経由の入力は維持し、IOCSで日本語入力を迂回しない。
F1・XFキーは変更しない。終了時は元の4キーを6バイト全て復元する。
外部シェルを呼ぶ前にも復元し、戻った後は再設定する。
外部起動のリダイレクト準備に失敗した場合もエディタ用の入力状態へ戻す。
Backspaceの動作を制限するオプションには介入せず、通常起動の既定値
`backspace=indent,eol,start` を使用する。明示したユーザー設定は尊重する。

修正版と共有先vim.xのSHA256はどちらも
`4c925d6212b61570157b0c7b2bb912212d3172ccae49df2951f6464a9bee985b`。
ビルドはbuild.log、make deployはdeploy.log。公式取得ソースは変更していない。

## 自動試験

`make check`は全24項目成功。all-check-results.jsonとcheck.logに保存した。
追加のtests/keyboard_check.pyでは次を実際のX68000用vim.xで実行する。

- test_feedinput/getcharで生のANSI矢印列と08がVimの特殊キーに認識されること。
- CP932の全角文字・半角カナ・英字を、矢印移動とBackspaceで編集できること。
- 挿入開始位置を越えた削除、行頭からの改行削除、コマンド行のBackspace。
- keyguard.xから4つの独自キー列を設定してVimを子プロセス起動し、
  終了後に同じ6バイトが戻ること。結果は `exit=0 restored=1`。

keyguard.c/keyguard.xはX68000用の試験補助ツール。
run68xの試験はキーのデコード・編集結果と復元を対象とし、XM6での物理キー入力とは区別する。

## 関連する上流テスト

現在の修正版でtest_backspace_opt、test_edit、test_termcodesを実行し、全て終了コード0。
個別に成功75・スキップ18、ファイル単位のスキップ1、失敗0。
全323ファイルのmake testは今回再実行していない。

| ファイル | 成功 | 個別スキップ | ファイル全体のスキップ |
|---|---:|---:|---|
| test_backspace_opt.vim | 3 | 0 | なし |
| test_edit.vim | 72 | 18 | なし |
| test_termcodes.vim | 0 | 0 | Unix専用のため1ファイル |

upstream-attempts.jsonに実行イベントの原本、upstream-results.jsonに各スキップのテスト名と理由、
upstream.logに起動記録を保存した。スキップは以下の前提による。

- Unix専用の端末コード・ファイル権限・長いファイル名の試験は、Human68kのAPIを対象にしていない。
  矢印とBackspaceの実入力は今回の専用試験とXM6で補う。
- 子Vimを端末ウィンドウへ起動する試験とスクリーンダンプは、端末機能・PTYと画面採取基盤が必要。
  本移植はHuman68kのテキストコンソールであり、その基盤を提供しない。
- Windows専用Shift+Backspaceの試験はWindows端末を前提とする。
- rightleft、xim、dnd、netbeans_intg、vartabs、terminalは本ビルドで未提供の機能。
  rightleftやvartabsがX68000で原理的に実装不能とは判定していない。
  XIMやDNDは今回のテキスト画面・ASK入力の対象外である。

## XM6での実キー確認

XM6 TypeG 3.38 / EXPERT / MC68000 10MHz / RAM 12MiB / Human68k 3.02 / ASK68K 3.02。
先の実入力試験で保存した次の2行をINPUT.TXTとして複写して使用した。
今回の最初の2行は再入力したものではない。

```text
日本語a1ｶﾅ
ｶﾅb2漢字
```

KV.BATで通常設定のVimを起動した。追加オプションはファイル名と `-w EDIT.KEY` の
出力記録のみで、入力ログ再生・検証用マッピングは使用していない。
Vim実行前後にkeydump.xを起動し、4キーの割り当ても記録した。

1. 実際の右キー4回で1行目の桁が1→3→5→7→8と変化し、全角文字の途中へ停止しない。
   左キーで1,7へ戻り、下キーで2,7の「字」、上キーで1,7の「a」へ戻った。
2. iで挿入モードへ入りBackspace。「語」だけが消えて「日本a1ｶﾅ」となった。
3. 挿入モードの右キー3回とBackspaceで「ｶ」を削除し「日本a1ﾅ」。
   左キーで移動しBackspaceで「a」を削除して「日本1ﾅ」となった。
   左キーでの移動そのものは文字を削除しなかった。
4. Returnで「日本」と「1ﾅ」に分割し、行頭のBackspaceで元の1行へ結合。
   挿入モードの下・上キーでも2,5→1,5へ移動した。
   再びReturnで3行にし、Escで通常モードへ戻った。
5. コマンド行で `:wx` まで入力し、実Backspaceでxを消して `:w` とした後、Returnで保存。
   SAVED.TXTの3行20バイトが期待値のCP932/CRLFに完全一致した。
6. :qで終了。BEFORE.KEYとAFTER.KEYの全バイトが一致し、元のHuman68kの割り当てへ復元された。
7. 同じファイルを通常設定で再起動。Vimへ追加入力する前に3行の表示を確認した。
   この時点のSECOND.KEYの長さは0だった。途中の画面取得で描画前の状態が続いたが、
   Vimの追加キー入力なしで描画完了を確認できたため、キー入力が起動の条件とは判定していない。
8. さらにi・F1からKANAを実入力し、XF5で「かな」を確定した。F1でASKを閉じ、
   実Backspaceで「な」、さらに「か」を1文字ずつ削除できた。
   Esc・:wで再保存し、最初の保存と全バイトが一致した。
9. 最後に手入力の `:so s` で読み取り専用の状態採取コマンドを一度だけ実行し、:qで終了。
   STATE.LOGでは文字列・CP932・dos改行、既定のbackspace、compatible=0、modified=0、
   エラー・警告が空であることを確認した。

最終ファイルは次の3行。

```text
日本
1ﾅ
ｶﾅb2漢字
```

EDIT.KEY/SECOND.KEYはそれぞれの実操作ログで、*.KEY.txtは特殊キーを可読化した写し。
STATE.EXは状態採取用Sの写しであり、本文・オプション・マッピングを書き換えない。
画像は元のXM6画面。今回の対象は通常・挿入モードの上下左右とBackspace、およびコマンド行の
Backspace。修飾付き矢印キーや他の特殊キー全てを検証したものではない。

![全角文字への右移動](xm6-keys-right-wide.jpg)
![下キーで次の行へ](xm6-keys-down.jpg)
![Backspaceで全角文字を削除](xm6-keys-backspace-wide.jpg)
![Backspaceで半角カナを削除](xm6-keys-backspace-kana.jpg)
![Backspaceで改行を削除](xm6-keys-backspace-newline.jpg)
![コマンド行のBackspace](xm6-keys-command-after-bs.jpg)
![ASKで新規に実入力した日本語](xm6-keys-ask-committed.jpg)
![実入力した日本語を一文字削除](xm6-keys-ask-backspace-one.jpg)
![再保存](xm6-keys-resaved.jpg)
'''
(o/'README.md').write_text(doc,encoding='utf-8')
r=p/'README.md'
t=r.read_text(encoding='utf-8').replace('移植確認23項目','移植確認24項目')
extra='\n上下左右のカーソルキーとBackspaceを通常設定で使用できます。挿入モードではBackspaceで文字・改行を削除できます。[原因・修正・自動試験とXM6確認](tests/key-input/README.md)を参照してください。\n'
if extra.strip() not in t:
    needle='## ランタイムと設定'
    assert needle in t
    t=t.replace(needle,extra+'\n'+needle,1)
r.write_text(t,encoding='utf-8')
r=p/'PORTING.md'
t=r.read_text(encoding='utf-8')
extra='\n## カーソルキーとBackspaceの区別\n\nHuman68kの既定の左キーはBackspaceと同じ08です。Vim実行中はDOS FNCKEYの25～28を退避し、矢印をANSIキー列へ一時変更します。終了時と外部シェル実行前に復元し、シェルから復帰すると再設定します。DOS/FEP入力は維持し、F1やXFキーは変更しません。Backspaceのオプションは上流の通常設定を使用します。[実装・回帰試験・XM6の実キー検証](tests/key-input/README.md)を参照してください。\n'
if extra.strip() not in t:r.write_text(t+extra,encoding='utf-8')
# Remove only the exact temporary probe launchers/files created by this task.
root=Path('E:/X68_DEV/shared')
temps=[(root/'KP.BAT',b'A:\\RAWKEYS.X\r\n'),(root/'VIM/KP.BAT',b'CD A:\\KEYTEST\r\nA:\\RAWKEYS.X\r\n')]
for f,data in temps:
    if f.exists():
        assert f.read_bytes()==data
        f.unlink()
f=root/'RAWKEYS.X'
if f.exists():
    assert sha(f)==sha(o/'rawkeys.x')
    f.unlink()
f=root/'VIM/RAWKEYS.LOG'
if f.exists():
    assert f.read_bytes()==b'0000001b\n'
    shutil.copy2(f,o/'first-probe-early-exit.log')
    f.unlink()
manifest={f.name:sha(f) for f in sorted(o.iterdir()) if f.is_file() and f.name!='manifest.json'}
(o/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n',encoding='utf-8')
print(json.dumps(report,ensure_ascii=False,indent=2))
