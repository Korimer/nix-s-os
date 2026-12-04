{ inputs, lib, ... }:
{
  imports = [
    inputs.flake-file.flakeModules.nix-auto-follow
  ];
  flake-file = {
    auto-follow.enable = true;
    nixConfig = import ./_substituters.nix;
    outputs = ''
      inputs: import ./make-flake.nix inputs
    '';
  };
}
