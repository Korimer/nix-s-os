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
        $CC -O2 -DNU='"${lib.getExe nushell}"' -DSH='"${lib.getExe fallbackShell}"' \
          ${./posix-nu.c} -o $out/bin/posix-nu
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
