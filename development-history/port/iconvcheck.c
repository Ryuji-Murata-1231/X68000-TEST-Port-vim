#include <stdio.h>
#include <iconv.h>
#include <errno.h>
int main(void) { const char *enc[]={"CP932","SJIS","SHIFT_JIS","UTF-8"}; for(int i=0;i<4;i++){iconv_t cd=iconv_open(enc[i],"UTF-8");printf("%s: %ld errno=%d\n",enc[i],(long)cd,errno);if(cd!=(iconv_t)-1)iconv_close(cd);} return 0; }
