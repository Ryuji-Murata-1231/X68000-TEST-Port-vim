from pathlib import Path
p=Path('os_x68k.c')
s=p.read_text()
s=s.replace('    unsigned long start = ticks();\n    do {', '    if (ms < 0) { fprintf(stderr,"BLOCK state=%d silent=%d exmode=%d msgsilent=%d\\n",State,silent_mode,exmode_active,msg_silent); exit(94); }\n    unsigned long start = ticks();\n    do {',1)
p.write_text(s)
