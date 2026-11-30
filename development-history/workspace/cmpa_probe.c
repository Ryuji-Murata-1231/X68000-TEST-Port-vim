#include <stdint.h>
#include <stdio.h>
int main(void) {
    const uint32_t values[]={0,1,0x10000,0x20000,0x7fff,0x8000,0xffff,0xffff0000,0x80000000,0x7fffffff};
    const int16_t sources[]={0,1,-1,0x7fff,(int16_t)0x8000};
    int failures=0;
    for(unsigned i=0;i<sizeof(values)/sizeof(*values);i++)
    for(unsigned j=0;j<sizeof(sources)/sizeof(*sources);j++) {
        uint32_t dst=values[i],src=(int32_t)sources[j],ans=dst-src;
        unsigned short sr;
        __asm__ volatile("move.l %1,%%a0; cmpa.w %2,%%a0; move.w %%sr,%0" : "=d"(sr) : "d"(dst),"d"(sources[j]) : "a0","cc");
        unsigned expected=(ans==0?4:0)|(ans>>31?8:0)|(dst<src?1:0)|(((dst^src)&(dst^ans))>>31?2:0);
        if((sr&15)!=expected) {
            printf("CMPA.W %08lx - %08lx flags=%x expected=%x\n",(unsigned long)dst,(unsigned long)src,sr&15,expected);
            ++failures;
        }
    }
    printf("CMPA.W: %d/50 failed\n",failures);
    return failures!=0;
}
