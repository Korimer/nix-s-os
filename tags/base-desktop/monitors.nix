{ lib, pkgs, ... }:
let
  kanshi-with-defaults = pkgs.writeShellScript "kanshi-with-default-conf" ''
    if [ -f "$XDG_CONFIG_HOME/.config/kanshi/config" ]; then
      ${pkgs.kanshi}/bin/kanshi
    else
      ${pkgs.kanshi}/bin/kanshi -c /etc/kanshi/config
    fi
  '';
in
{
  environment.systemPackages = [ pkgs.kanshi ];
    systemd.user.services.kanshi = {
      description = "kanshi output configuration";
      wantedBy = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      enableDefaultPath = false;
      serviceConfig = {
        ExecStart = kanshi-with-defaults;
        Restart = "on-failure";
      };
    };
}
