{ presets, pkgs, ... }:
{
  imports = [ presets.wayland-desktop ];
  programs.wayfire = {
    enable = true;
    xwayland.enable = true;
    plugins = with pkgs.wayfirePlugins; [
      wcm
      wayfire-plugins-extra
    ];
  };
}
