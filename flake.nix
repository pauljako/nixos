{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs";
    nixpkgs-unstable-fixed.url = "github:nixos/nixpkgs/85fa8e20809175bd4902441d0684e4b1130aae2e";
    home-manager = {
      url = "github:nix-community/home-manager/release-24.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager-unstable-fixed = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable-fixed";
    };
    home-manager-unstable = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-unstable,
    nixpkgs-unstable-fixed,
    home-manager,
    home-manager-unstable,
    home-manager-unstable-fixed,
    ...
  } @ inputs: {
    formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.alejandra;
    formatter.aarch64-linux = nixpkgs.legacyPackages.x86_64-linux.alejandra;
    nixosConfigurations = {
      MacBookPro = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./MacBookPro
          home-manager.nixosModules.home-manager
          {
            imports = [./MacBookPro/users/home-manager.nix];
            home-manager.extraSpecialArgs = {inherit inputs;};
          }
        ];
        specialArgs = {inherit inputs;};
      };
      MangoPi = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          ./MangoPi/configuration.nix
        ];
        specialArgs = {inherit inputs;};
      };
      PowerFlow = nixpkgs-unstable-fixed.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          ./PowerFlow
          home-manager-unstable-fixed.nixosModules.home-manager
          {
            imports = [./PowerFlow/users/home-manager.nix];
          }
        ];
        specialArgs = {inherit inputs;};
      };
      BlizzardVPS = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./BlizzardVPS/configuration.nix
        ];
        specialArgs = {inherit inputs;};
      };
    };
  };
}
