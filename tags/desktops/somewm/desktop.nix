{ inputs, pkgs, ... }:
let
  somewmpkgs = inputs.somewm.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  environment.systemPackages = [ somewmpkgs.somewm ];
  services.displayManager.sessionPackages = [ somewmpkgs.somewm ];
}

