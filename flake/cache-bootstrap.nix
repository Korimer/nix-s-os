{ config, ... }:
let
  nixConfig = import ./_substituters.nix;
in
{
  perSystem = { pkgs, lib, ... }: let 
    varsToKeep = lib.concatStringsSep "," [
      "NIX_CONFIG" "NH_BYPASS_ROOT_CHECK" "NH_FLAKE"
      "SSH_ASKPASS" "SSH_AUTH_SOCK"
    ];
    experimental-features = lib.concatStringsSep " " [
      "nix-command" "flakes" "pipe-operators"
    ];
    nix = if (config ? nix) && (config.nix ? package) then config.nix.package else pkgs.nix;
    bootstrap-cache = pkgs.writeShellApplication {
      name = "bootstrap-cache";
      runtimeInputs = [ pkgs.nh nix ];
      text = ''
        export NIX_CONFIG="''${NIX_CONFIG:-}
        experimental-features = ${experimental-features} 
        extra-substituters = ${lib.concatStringsSep " " nixConfig.extra-substituters}
        extra-trusted-public-keys = ${lib.concatStringsSep " " nixConfig.extra-trusted-public-keys}
        "
        export NH_BYPASS_ROOT_CHECK=true
        exec sudo --preserve-env=${varsToKeep} nh os "$@"
      '';
    };
  
  in
  {
    apps.bootstrap-build = { type = "app"; program = lib.getExe bootstrap-cache; };
  };
}
