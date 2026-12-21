{ pkgs, ... }:
let
  kanshi-with-defaults = pkgs.writeShellScript "kanshi-with-default-conf" ''
    if [ -f "''${XDG_CONFIG_HOME:-$HOME/.config}/kanshi/config" ]; then
      exec ${pkgs.kanshi}/bin/kanshi
    else
      exec ${pkgs.kanshi}/bin/kanshi -c /etc/kanshi/config
    fi
  '';
in
{
  systemd.user.services.kanshi = {
    description = "kanshi output management";
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = kanshi-with-defaults;
      Restart = "on-failure";
    };
  };

  systemd.services.kanshi-resume =
  let
    targets = [
      "suspend.target"
      "hibernate.target"
      "hybrid-sleep.target"
      "suspend-then-hibernate.target"
    ];
  in {
    description = "Restart kanshi after resume";
    wantedBy = targets;
    after = targets;
    path = [ pkgs.systemd pkgs.gawk ];
    serviceConfig.Type = "oneshot";
    script = ''
      loginctl list-users --no-legend | awk '{print $2}' | while read -r user; do
        systemctl --user -M "$user@" try-restart kanshi.service || true
      done
    '';
  };
}
