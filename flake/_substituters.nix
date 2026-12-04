let
  toSubstituters = map (l: builtins.elemAt l 0);
  toTrustedKeys = map (l: builtins.elemAt l 1);

  allPairs = [
    # https://github.com/xddxdd/nix-cachyos-kernel ... but specifically the flake.nix
    [ "https://cache.lantian.pub/lantian" "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="               ]
    [ "https://hyprland.cachix.org"       "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=" ]
  ];
in
{
  extra-substituters = toSubstituters allPairs;
  extra-trusted-public-keys = toTrustedKeys allPairs;
}
