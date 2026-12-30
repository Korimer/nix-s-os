{ flake-file.inputs = {

  # Low-Level
  bootvine.url = "git+https://codeberg.org/wvhulle/bootvine";
  nix-cachyos-kernel = {
    url = "github:xddxdd/nix-cachyos-kernel/release";
    inputs.nixpkgs.autoFollow = false; # Nukes the cache otherwise
  };

  #flake-parts modules
  flake-parts.url = "github:hercules-ci/flake-parts";
  flake-root.url = "github:srid/flake-root";
  easy-hosts.url = "github:tgirlcloud/easy-hosts";
  agenix.url = "github:ryantm/agenix";
  flake-file.url = "github:denful/flake-file";
  import-tree.url = "github:denful/import-tree";
  agenix-rekey = {
    url = "github:oddlama/agenix-rekey";
     # follows is important to prevent hash mismatches
    inputs.nixpkgs.follows = "nixpkgs";
  };

  #nixos modules
  flatpak.url = "github:gmodena/nix-flatpak";
  home-manager.url = "github:nix-community/home-manager";
  korimer-mini-server.url = "github:Korimer/MinimalNixServer";
  nixos-hardware.url = "github:nixos/nixos-hardware";
  vpn-confinement.url = "github:Maroka-chan/VPN-Confinement";

  #apps
  helium.url = "github:vikingnope/helium-browser-nix-flake";
  korimer-waybar.url = "github:Korimer/Waybar-Config";
  nix-index-database.url = "github:nix-community/nix-index-database"; # comma
  nib = { # an lsp counts as an app right
    url = "github:manic-systems/nib"; 
    inputs.nixpkgs.autoFollow = false;
    #inputs.fenix.inputs.nixpkgs.autoFollow = false;
  };

  #normal software (desktops/wms)
  mango.url = "github:mangowm/mango";
  niri-flake.url = "github:epireyn/niri-flake";
  piri.url = "github:Asthestarsfalll/piri";
  somewm.url = "github:trip-zip/somewm";
  triad = {
    url = "github:greenm01/triad";
    # technically true
    # but false lets us edit it in-place
    flake = false;
  };

  # Honorary mental illness (niri fullscreen manager)
  nfsm-flake.url = "github:gvolpe/nfsm";

  #Mental illness
  hyprland = {
    url = "github:hyprwm/Hyprland/v0.57.0";
    inputs.nixpkgs.autoFollow = false;
  };
  hyprgrass.url = "github:horriblename/hyprgrass";
  hyprsplit.url = "github:shezdy/hyprsplit";
  hyprspace.url = "github:KZDKM/Hyprspace";
  hypr-dynamic-cursors.url = "github:VirtCode/hypr-dynamic-cursors";
  # Hyprfocus, Hyprbars, Borders-plus-plus
  hyprland-plugins.url = "github:hyprwm/hyprland-plugins";

  #meta
  self = {};
  systems.url = "github:nix-systems/default";
  nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.xz";
  stablepkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.xz";

  #likely unused/to be replaced
  #fenix.url = "github:nix-community/fenix";
  nnwg.url = "github:Korimer/NNWG";
  #nixflix.url = "github:Korimer/nixflix-customize-waittime";
};}
