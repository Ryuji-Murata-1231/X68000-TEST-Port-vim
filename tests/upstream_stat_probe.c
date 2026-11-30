#include <stdio.h>
#include <sys/stat.h>
#include <x68k/dos.h>
#include <errno.h>

int main(void)
{
    struct dos_filbuf fb;
    struct stat st;
    int rc = _dos_files(&fb, "src/xxd.x", 0x37);
    printf("DOS_FILES rc=%d attr=%02x ext=%02x,%02x,%02x\n", rc,
           (unsigned char)fb.atr, (unsigned char)fb.ext[0],
           (unsigned char)fb.ext[1], (unsigned char)fb.ext[2]);
    rc = stat("src/xxd.x", &st);
    printf("stat rc=%d mode=%06lo execute_bits=%03lo errno=%d\n", rc,
           (unsigned long)st.st_mode, (unsigned long)(st.st_mode & 0111), errno);
    return rc != 0;
}
