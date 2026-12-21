#include <stdio.h>
#include <unistd.h>

int main(int argc, char **argv) {
  int login = argv[0][0] == '-';
  if (!login && argc == 1 && isatty(0) && isatty(1)) {
    char *nu_argv[] = { NU, NULL };
    execv(NU, nu_argv);
  }
  execv(SH, argv);
  perror("posix-nu");
  return 127;
}
