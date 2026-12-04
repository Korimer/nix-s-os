{ inputs, pkgs, ... }:
{
  nixpkgs.overlays = [
    inputs.nix-cachyos-kernel.overlays.pinned
  ] ;
  # Alternatively, cachyos-latest, cachyos-bore, etc...
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
}
