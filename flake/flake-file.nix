{ inputs, lib, ... }:
{
  imports = [
    inputs.flake-file.flakeModules.default
    inputs.flake-file.flakeModules.auto-follow # not to be confused with nix-auto-follow
  ];
  flake-file = {
    nixConfig = import ./_substituters.nix;
    outputs = ''
      inputs: import ./make-flake.nix inputs
    '';
  };
}
