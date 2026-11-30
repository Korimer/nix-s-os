let
  posix-nu = { lib, bashInteractive, nushell, runCommandCC, symlinkJoin }:
    let
      launcher = runCommandCC "posix-nu-launcher" { } ''
        mkdir -p $out/bin
        cat > posix-nu.c <<'EOF'
        #include <stdio.h>
        #include <unistd.h>

        int main(int argc, char **argv) {
          /* no arguments + a terminal = interactive session */
          if (argc == 1 && isatty(0) && isatty(1)) {
            int login = argv[0][0] == '-';
            char *nu_argv[] = { "nu", login ? "--login" : NULL, NULL };
            execv(NU, nu_argv);
            /* exec failed: fall through to bash so you're never locked out */
          }
          /* anything else (-c, scripts, pipes, ssh commands): real bash, same argv */
          execv(SH, argv);
          perror("posix-nu");
          return 127;
        }
        EOF
        $CC -O2 -DNU='"${lib.getExe nushell}"' -DSH='"${bashInteractive}/bin/bash"' \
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
