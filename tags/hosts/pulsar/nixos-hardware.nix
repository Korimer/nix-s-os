{ inputs, ... }:
{
  imports = with inputs.nixos-hardware.flakeModules; [
    common-gpu-amd
    common-cpu-amd
    common-pc-laptop
    common-pc-laptop-ssd
  ];
  boot.kernelModules = [ "amdgpu" ];
}
