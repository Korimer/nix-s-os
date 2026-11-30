{ pkgs, self, ... }:
{
  users.defaultUserShell = self.packages.posix-nu;
}
