{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  programs.nh.enable = true;
  programs.wireshark.enable = true;
  environment.systemPackages = with pkgs; [
    # cool dev stuff
    live-server
    grub2
    parted

    # shells/langs
    powershell
    python3

    # system utils
    unzip
    p7zip
    wget
    ripgrep

    # blue collar maxxing
    slack
    teams-for-linux

    # chud maxxing
    (pkgs.discord.override {
      unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.jq ];
        postInstall = (old.postInstall or "") + ''
          for app in $out/opt/*/; do
            jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
              "$app/resources/build_info.json" > build_info.json
            install -m444 build_info.json "$app/resources/build_info.json"
          done
        '';
      });
    })
  ];
}
