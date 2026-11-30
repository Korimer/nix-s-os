{ pkgs, self, ... }:
{
  users.defaultUserShell = self.packages.${pkgs.stdenv.hostPlatform.system}.posix-nu;
}
