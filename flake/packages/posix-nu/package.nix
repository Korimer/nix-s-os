let
  posix-nu = {
    nushell,
    dash,
    fallbackShell ? dash,
    lib,
    runCommandCC,
    symlinkJoin
  }:
    let
      launcher = runCommandCC "posix-nu-launcher" { } ''
        mkdir -p $out/bin
        cat > posix-nu.c <<'EOF'
        #include <stdio.h>
        #include <unistd.h>

        int main(int argc, char **argv) {
          /* Assume interactive if no arguments are provided and is running in a terminal */
          if (argc == 1 && isatty(0) && isatty(1)) {
            int login = argv[0][0] == '-';
            char *nu_argv[] = { NU, login ? "--login" : NULL, NULL };
            execv(NU, nu_argv);
          }
          /* Otherwise, assume posix compliance is necessary */
          execv(SH, argv);
          perror("posix-nu");
          return 127;
        }
        EOF
        $CC -O2 -DNU='"${lib.getExe nushell}"' -DSH='"${lib.getExe fallbackShell}"' \
          posix-nu.c -o $out/bin/posix-nu
      '';
    in
    symlinkJoin {
      name = "posix-nu";
      paths = [ launcher nushell ];
      passthru.shellPath = "/bin/posix-nu";
      meta.mainProgram = "posix-nu";
    };
in
{
  perSystem = { pkgs, ... }: {
    packages.posix-nu = pkgs.callPackage posix-nu { };
  };
}
