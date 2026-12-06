{ self, pkgs, ... }:
{
  nixpkgs.overlays = [ (final: prev: {
    inherit (prev.lixPackageSets.stable)
      nixpkgs-review
      nix-eval-jobs
      nix-fast-build
      colmena;
  }) ];

  nix.package = pkgs.lixPackageSets.stable.lix;
  nix.settings.substituters = self.substituters.extra-substituters;
  nix.settings.trusted-public-keys = self.substituters.extra-trusted-public-keys;
  nix.settings.experimental-features = [ "nix-command" "flakes" "pipe-operator" "flake-self-attrs" ];
}
