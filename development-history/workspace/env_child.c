#include <stdio.h>
#include <stdlib.h>
int main(void) {
 FILE *fp=fopen("ENVDUMP.TXT","wb");
 fprintf(fp,"CUSTOM=%s\nVIMRUNTIME=%s\n",getenv("CUSTOM")?getenv("CUSTOM"):"MISSING",getenv("VIMRUNTIME")?getenv("VIMRUNTIME"):"MISSING");
 fclose(fp);return 0;
}
