# Referenced from https://github.com/liff/waveforms-flake/blob/main/data/packages.json
{ pkgs, ... }:
let
  waveformspkg = import ./_waveforms.nix;
  adeptpkg = import ./_adept2-runtime.nix;
in
{
  perSystem.packages = {
    waveforms = pkgs.callPackage waveformspkg {};
    adept2-runtime = pkgs.callPackage adeptpkg {};
  };
}

