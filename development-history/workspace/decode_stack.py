from pathlib import Path
import json,subprocess
d=json.loads(Path('/c/Users/gunda/Documents/ChatGPT/X68000_TEST_vim/cpu-state.json').read_text(encoding='utf-8-sig'))
base=int(d['guestbase'],16)
entries=[(i,int(x,16)-base) for i,x in enumerate(d['stack']) if 0<=int(x,16)-base<0x290000]
addresses=[hex(v) for i,v in entries]
p=subprocess.run(['m68k-xelf-addr2line','-f','-e','/e/X68_DEV/projects/vim/vim.x.elf',*addresses],stdout=subprocess.PIPE,text=True,check=True)
lines=p.stdout.splitlines()
for j,(i,v) in enumerate(entries):
 print(i,hex(v),lines[j*2],lines[j*2+1])
