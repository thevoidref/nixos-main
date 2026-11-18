{
  description = "NixOS fleet";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, ... }:
  let
    hosts = import ./hosts/registry.nix;
  in {
    nixosConfigurations = builtins.mapAttrs (hostname: hostCfg:
      nixpkgs.lib.nixosSystem {
        system = hostCfg.system;
        specialArgs = { inherit inputs hostname hostCfg; };
        modules = [
          ./hosts/${hostname}   # Machine: hardware, GPU, specifics
          ./hosts/setup.nix     # Common base, display, environments
          ./users/setup.nix     # Users and roles
          inputs.nix-index-database.nixosModules.nix-index  # comma
        ];
      }
    ) hosts;
  };
}
