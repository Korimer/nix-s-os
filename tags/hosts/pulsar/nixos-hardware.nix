{ inputs, ... }:
{
  imports = with inputs.nixos-hardware.nixosModules; [
    common-gpu-amd
    common-cpu-amd
    common-pc-laptop
    common-pc-laptop-ssd
  ];
  boot.kernelModules = [ "amdgpu" ];
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="platform", DRIVER=="i2c_designware", ATTR{power/control}="on"
    ACTION=="add", SUBSYSTEM=="i2c", KERNEL=="i2c-ELAN0542:00", ATTR{power/control}="on"
  '';
}
