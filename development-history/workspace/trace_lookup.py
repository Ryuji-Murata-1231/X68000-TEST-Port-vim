from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/build/src/ex_docmd.c')
s=p.read_text()
needle='    return p;\n}\n\n#if defined(FEAT_EVAL)\ntypedef struct'
assert needle in s
s=s.replace(needle,'''    if (eap->cmdidx == CMD_SIZE && eap->cmd[0] >= 'a' && eap->cmd[0] <= 'z')
        fprintf(stderr,"X68LOOK text=[%s] p=[%s] diff=%ld len=%d vim9=%d lookup=%lx idx1=%d idx2=%d\\n",eap->cmd,p,(long)(p-eap->cmd),len,vim9,(long)lookup,cmdidxs1[CharOrdLow(eap->cmd[0])],cmdidxs2[CharOrdLow(eap->cmd[0])][CharOrdLow(eap->cmd[1])]);
'''+needle)
p.write_text(s)
