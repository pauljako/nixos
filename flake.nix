{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-unstable,
    ...
  } @ inputs: {
    nixosConfigurations = {
      MacBookPro = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./MacBookPro/configuration.nix
        ];
      };
      MangoPi = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          ./MangoPi/configuration.nix
        ];
      };
      PowerFlow = nixpkgs-unstable.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          ./PowerFlow
        ];
      };
      BlizzardVPS = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./BlizzardVPS/configuration.nix
        ];
      };
    };
  };
}
