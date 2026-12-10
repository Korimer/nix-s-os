{ inputs, pkgs, ... }:
let
  agere = inputs.agenix-rekey;
in
{
  environment.systemPackages = [ agere.packages.${pkgs.stdenv.hostPlatform.system}.default ];
}
