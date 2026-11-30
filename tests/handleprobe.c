#include <stdio.h>
#include <fcntl.h>
#include <unistd.h>
#include <errno.h>
int main(void) {
  int fds[42], count, saved_errno, last = -1;
  for (count = 0; count < 42; ++count) {
    fds[count] = open("A:\\JPSTATE.LOG", O_RDONLY);
    if (fds[count] < 0) break;
    last = fds[count];
  }
  saved_errno = errno;
  FILE *out = fopen("A:\\HANDLES.LOG", "wb");
  if (out) {
    fprintf(out, "opened=%d\nlast_fd=%d\nerrno=%d\n", count, last, saved_errno);
    fclose(out);
  }
  while (count > 0) close(fds[--count]);
  return last >= 46 ? 0 : 1;
}
