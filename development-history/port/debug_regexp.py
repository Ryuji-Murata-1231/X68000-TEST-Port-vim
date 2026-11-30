from pathlib import Path
body='{ FILE *df=fopen("REGDIAG.TXT","wb"); if(df) { fprintf(df,"%s:%d self=%p caller=%p\\n",__FILE__,__LINE__,vim_regcomp,__builtin_return_address(0)); fclose(df); } exit(90); }'
for name in ['regexp.c','regexp_bt.c','regexp_nfa.c']:
 p=Path('build/src')/name
 s=(Path('../../sources/vim/src')/name).read_text()
 s=s.replace('iemsg(e_null_argument);',body)
 s=s.replace('IEMSG_RET_NULL(e_null_argument);',body)
 if name=='regexp.c':
  start=s.index('vim_regcomp(char_u *expr_arg, int re_flags)')
  idx=s.index('\n{',start)+2
  s=s[:idx]+'\n    if (expr_arg == NULL) '+body+s[idx:]
 p.write_text(s)
