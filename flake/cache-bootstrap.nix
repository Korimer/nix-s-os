let
  nixConfig = import ./_substituters.nix;
in
{
  perSystem = { pkgs, lib, ... }: let 
    bootstrap-cache = pkgs.writeShellApplication {
      name = "bootstrap-cache";
      runtimeInputs = [ pkgs.nh ];
      text = ''
        export NIX_CONFIG="''${NIX_CONFIG:-}
        extra-substituters = ${lib.concatStringsSep " " nixConfig.extra-substituters}
        extra-trusted-public-keys = ${lib.concatStringsSep " " nixConfig.extra-trusted-public-keys}
        "
        export NH_BYPASS_ROOT_CHECK=true
        exec sudo --preserve-env=NIX_CONFIG,NH_BYPASS_ROOT_CHECK nh os "$@"
      '';
    };
  
  in
  {
    apps.bootstrap-cache = { type = "app"; program = lib.getExe bootstrap-cache; };
  };
}
