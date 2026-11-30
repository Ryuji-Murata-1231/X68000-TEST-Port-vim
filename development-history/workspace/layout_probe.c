#include "vim.h"
#include <stddef.h>
int main(void) {
 printf("jump_where=%u while_end=%u for_end=%u\n",
 (unsigned)offsetof(jump_T,jump_where),(unsigned)offsetof(whileloop_T,while_end),(unsigned)offsetof(forloop_T,for_end));
 return 0;
}
