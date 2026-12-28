{ pkgs, inputs, ... }:
let
  # Nixpkgs PR https://github.com/NixOS/nixpkgs/pull/602184
  src = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/4008240a86978e4389506aa0dff4897dcaaed56e.tar.gz";
    sha256 = "sha256-aa/G11K/kM74VwETN7yxHGWcm2sxZGi6bYlDlvvlbfk=";
  };
 
  newRiverModules = "${src}/nixos/modules/programs/wayland";

  # Window manager isnt yet packaged
  triad = "${inputs.river-next}/window-managers/triad/package.nix";
in
{
  # Grab the new river pr early
  disabledModules = [
    "programs/wayland/river.nix"
    "programs/wayland/river-classic.nix"
  ];
 
  imports = [
    "${newRiverModules}/river.nix"
    "${newRiverModules}/river-classic.nix"
  ];

  # Actual river conf
  programs.river = {
    enable = true;
    xwayland.enable = true;
    windowManager = pkgs.callPackage triad {};
  };
}
