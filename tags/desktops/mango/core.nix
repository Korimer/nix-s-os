{ inputs, presets, ... }:
{
  imports = [
    inputs.mango.nixosModules.mango 
    presets.wayland-desktop
  ];
  programs.mango.enable = true;
}
