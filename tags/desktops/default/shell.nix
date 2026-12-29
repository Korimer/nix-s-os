{ pkgs, self, ... }:
let posix-nu = self.packages.${pkgs.stdenv.hostPlatform.system}.posix-nu; in
{
  users.defaultUserShell = self.packages.${pkgs.stdenv.hostPlatform.system}.posix-nu;
  environment.shells = (with pkgs; [ bash zsh fish ]) ++ [ posix-nu ];
}
