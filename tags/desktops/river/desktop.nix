{ pkgs, inputs, ... }:
let
  # Triad package is broken thanks to requiredNimVersion (lol)
  triadSrc = pkgs.applyPatches (let
    in {
    name = "triad-src";
    src = inputs.triad;
    postPatch = ''
      sed -i '/requiredNimVersion/d' flake.nix
      # Why the hell do you have shells as an explicit input bruh
      sed -i '/pkgs.noctalia-shell/d' flake.nix
      sed -i '/dankShell/d' flake.nix
      '';
  });

  # because modules depend on pkgs, but we patch with pkgs above
  # And you need to import modules...
  # Referencing nixosModules causes this to explode
  triadpkgs = ((import "${triadSrc}/flake.nix").outputs {
    self = null;
    nixpkgs = inputs.nixpkgs;
  }).packages.${pkgs.stdenv.hostPlatform.system};
  # Luckily, since version is external packages don't care about version, this is safe!

  # They forgor :skull: to advertise the session they created
  triadSessionPatch = triadpkgs.triadSession.overrideAttrs
    (final: prev: {
      passthru.providedSessions = [ "river-triad" ];
    });

  managerLoopWithEnvironment = pkgs.writeShellScript "triad-manager-loop-systemd" ''
    systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE
    systemctl --user --no-block restart wayle.service
    exec ${triadpkgs.managerLoop}/bin/triad-manager-loop
  '';
in
{
  environment.systemPackages = [
    pkgs.river
    triadpkgs.triad
    triadSessionPatch
  ];

  services.displayManager.sessionPackages = [ triadSessionPatch ];

  environment.sessionVariables.TRIAD_MANAGER_LOOP = "${managerLoopWithEnvironment}";
}
