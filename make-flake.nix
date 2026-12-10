inputs@{...}:
let
  modules = import ./modules.nix inputs;
  systems = import inputs.systems;
in
inputs.flake-parts.lib.mkFlake { inherit inputs; }
  {
    flake = {
      # output inputs for easier debugging
      inputs = inputs;
      substituters = import ./flake/_substituters.nix;
    };
    systems = systems;
    debug = true;

    imports = [
      (inputs.import-tree ./flake)
      ./inputs.nix

      inputs.easy-hosts.flakeModule
      inputs.flake-file.flakeModules.default
      inputs.agenix-rekey.flakeModule
      #inputs.flake-root.flakeModule.flakeModule
    ];

    easy-hosts = {
      hosts = modules.hosts;
      perTag = modules.perTag; 
      useGlobalPkgs = false;
      shared.modules = [
        ({config,...}:
         { _module.args.stablePkgs = inputs.stablepkgs.legacyPackages.${config.nixpkgs.hostPlatform.system}; })
      ];
      shared.specialArgs = { presets = modules.presets; };
    };

  }
