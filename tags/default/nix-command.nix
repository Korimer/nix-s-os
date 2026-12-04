{ self, ... }:
{
  nix.settings.substituters = self.substituters.extra-substituters;
  nix.settings.trusted-public-keys = self.substituters.extra-trusted-public-keys;
  nix.settings.experimental-features = [ "nix-command" "flakes" "pipe-operators"];
}
