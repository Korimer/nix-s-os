{ presets, lib, ... }:
{
  imports = [ presets.wayland-desktop ];
  services.xserver.windowManager.qtile.enable = true;
  #services.displayManager.defaultSession = "qtile";

  # Enabled by default. kys gnome
  services.gnome.gnome-keyring.enable = lib.mkForce false;
}
