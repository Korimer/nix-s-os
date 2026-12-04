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
  environment.etc."sway/config.d/10-systemd-session.conf".text =
  let
    envVars = builtins.concatStringsSep " " [
      "XDG_CURRENT_DESKTOP=sway"
      "WAYLAND_DISPLAY"
      "SWAYSOCK" "I3SOCK"
      "XCURSOR_SIZE" "XCURSOR_THEME"
    ];
    updateEnv = "dbus-update-activation-environment --systemd ${envVars}";
    startSession = "systemctl --user start sway-session.target";
  in
  ''
  exec "${updateEnv} && ${startSession}"
  '';

  security.polkit.enable = true;
}
