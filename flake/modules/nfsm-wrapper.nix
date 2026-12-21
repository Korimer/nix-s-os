# To use this in your own config, add to your flake inputs:
#
#   nfsm-flake.url = "github:gvolpe/nfsm";
#   korimer-flake = {
#     url = "github:Korimer/nix-s-os";
#     inputs.nfsm-flake.follows = "nfsm-flake";
#   };
#
# Then import the module:
#   NixOS:        korimer-flake.nixosModules.nfsm-wrapper
#   Home Manager: korimer-flake.homeModules.nfsm-wrapper
#
# and enable it in that same configuration:
#   programs.niri.nfsm.enable = true;
#
# Lix users: if nfsm fails with "URL literals are deprecated", add
# `--extra-deprecated-features url-literals` to your command.
{ inputs, ... }:
let
  mkWrapper = pkgs: toWrap:
    let
      pre-patch = inputs.nfsm-flake.packages.${pkgs.stdenv.hostPlatform.system}.${toWrap};
    in
    pkgs.writeShellScriptBin toWrap ''
      export NFSM_SOCKET="/run/user/$(${pkgs.coreutils}/bin/id -u)/nfsm.sock"
      exec ${pkgs.lib.getExe pre-patch} "$@"
    '';

  mkOptions = lib: {
    programs.niri.nfsm.enable = lib.mkEnableOption "the nfsm-cli wrapper";
  };
in
{
  flake.nixosModules.nfsm-wrapper = { config, lib, pkgs, ... }: {
    options = mkOptions lib;
    config = lib.mkIf config.programs.niri.nfsm.enable {
      environment.systemPackages = [ (lib.hiPrio (mkWrapper pkgs "nfsm-cli")) ];
      systemd.user.services.nfsm-server = {
        description = "Nfsm server, running under your uid";
        wantedBy = [ "graphical-session.target" ];
        partOf = [ "graphical-session.target" ];
        after = [ "graphical-session.target" ];
        path = [ config.programs.niri.package ];
        preStart = "${pkgs.coreutils}/bin/rm -f %t/nfsm.sock";
        serviceConfig = {
          ExecStart = lib.getExe (mkWrapper pkgs "nfsm");
          Restart = "on-failure";
        };
      };
    };
  };
  flake.homeModules.nfsm-wrapper = { config, lib, pkgs, ... }: {
    options = mkOptions lib;
    config = lib.mkIf config.programs.niri.nfsm.enable {
      home.packages = [ (lib.hiPrio (mkWrapper pkgs "nfsm-cli")) ];
      systemd.user.services.nfsm-server = {
        Unit.Description = "Nfsm server, running under your uid";
        Service.Restart = "on-failure";
        Unit.PartOf = [ "graphical-session.target" ];
        Unit.After = [ "graphical-session.target" ];
        Install.WantedBy = [ "graphical-session.target" ];
        Service.ExecStartPre = "${pkgs.coreutils}/bin/rm -f %t/nfsm.sock";
        Service.ExecStart = lib.getExe (mkWrapper pkgs "nfsm");
      };
    };
  };
}
