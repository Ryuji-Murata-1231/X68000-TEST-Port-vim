#include <stdio.h>
int main(int argc,char **argv) {
 FILE *fp=fopen("ARGS.TXT","wb");if(!fp)return 2;
 fprintf(fp,"argc=%d\r\n",argc);
 for(int i=0;i<argc;i++) fprintf(fp,"%d:%s\r\n",i,argv[i]);
 fclose(fp);printf("argc=%d saved\n",argc);return 0;
}
