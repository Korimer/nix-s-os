{ inputs, pkgs, ... }:
{
  # don't make its nixpkgs follow yours: that gives other store paths, and you
  # get to compile them yourself
  environment.systemPackages = [ inputs.nib.packages.${pkgs.stdenv.hostPlatform.system}.default ];
}
