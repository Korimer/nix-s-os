{ inputs, pkgs, ... }:
{
  nix.settings.substituters = [ "https://cache.lantian.pub/lantian" ];
  nix.settings.trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ];
  nixpkgs.overlays = [
    inputs.nix-cachyos-kernel.overlays.pinned
  ] ;
  # Alternatively, cachyos-latest, cachyos-bore, etc...
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-lts;
}
