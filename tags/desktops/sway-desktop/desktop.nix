{ config, pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    wl-clipboard # Copy/Paste functionality.
    mako # Notification utility.
  ];

  # i hate you gnooooooooooome
  services.gnome.gnome-keyring.enable = false;

  # Enable Sway.
  programs.sway = {
    enable = true;
    package = pkgs.swayfx;
    xwayland.enable = true;
    wrapperFeatures.gtk = true;
  };

  systemd.user.targets.sway-session = {
    description = "sway compositor session";
    bindsTo = [ "graphical-session.target" ];
    wants = [ "graphical-session-pre.target" ];
    after = [ "graphical-session-pre.target" ];
  };

  # /etc/sway/config.d/ is automatically sourced by default
  # Convenient!

  security.polkit.enable = true;
}
