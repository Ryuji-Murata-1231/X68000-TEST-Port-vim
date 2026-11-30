from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim')
s=Path('E:/X68_DEV/shared/KEYTEST')
o=p/'tests/key-input'
assert not (s/'EDIT.TXT').exists()
data=(p/'tests/cursor-visibility/mixed-input/01-input.txt').read_bytes()
(s/'EDIT.TXT').write_bytes(data)
(o/'INPUT.TXT').write_bytes(data)
shutil.copy2(o/'keydump.x',s/'KD.X')
(s/'KV.BAT').write_bytes(b'A:\\KEYTEST\\KD.X A:\\KEYTEST\\BEFORE.KEY\r\nA:\\VIM.X -w A:\\KEYTEST\\EDIT.KEY A:\\KEYTEST\\EDIT.TXT\r\nA:\\KEYTEST\\KD.X A:\\KEYTEST\\AFTER.KEY\r\n')
(s/'S').write_text("call writefile([json_encode({'lines':getline(1,'$'),'line':line('.'),'col':col('.'),'encoding':&encoding,'fileformat':&fileformat,'backspace':&backspace,'compatible':&compatible,'error':v:errmsg,'warning':v:warningmsg,'modified':&modified})], 'STATE.LOG')\n",encoding='ascii')
shutil.copy2(s/'KV.BAT',o/'KV.BAT')
shutil.copy2(s/'S',o/'STATE.EX')
