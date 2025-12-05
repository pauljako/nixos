{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-2405.url = "github:nixos/nixpkgs/nixos-24.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager-unstable = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    apple-silicon-support = {
      url = "github:nix-community/nixos-apple-silicon";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser-unstable = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v0.4.3";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    rodeonix = {
      url = "git+https://git.pauljako.de/rodeo/rodeonix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      nixpkgs-2405,
      home-manager,
      home-manager-unstable,
      apple-silicon-support,
      zen-browser,
      zen-browser-unstable,
      nix-index-database,
      lanzaboote,
      rodeonix,
      ...
    }@inputs:
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.alejandra;
      formatter.aarch64-linux = nixpkgs.legacyPackages.aarch64-linux.alejandra;
      nixosConfigurations = {
        MacBookPro = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./MacBookPro
            home-manager.nixosModules.home-manager
            {
              imports = [ ./MacBookPro/users/home-manager.nix ];
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.useGlobalPkgs = true;
            }
          ];
          specialArgs = { inherit inputs; };
        };
        MacBook = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./MacBook
            home-manager.nixosModules.home-manager
            {
              imports = [ ./MacBook/users/home-manager.nix ];
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.useGlobalPkgs = true;
            }
          ];
          specialArgs = { inherit inputs; };
        };
        PowerTop = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./PowerTop
            home-manager.nixosModules.home-manager
            nix-index-database.nixosModules.nix-index
            lanzaboote.nixosModules.lanzaboote
            {
              imports = [ ./PowerTop/users/home-manager.nix ];
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.useGlobalPkgs = true;
            }
          ];
          specialArgs = { inherit inputs; };
        };
        MangoPi = nixpkgs.lib.nixosSystem {
          system = "aarch64-linux";
          modules = [
            ./MangoPi/configuration.nix
          ];
          specialArgs = { inherit inputs; };
        };
        PowerFlow = nixpkgs-unstable.lib.nixosSystem {
          system = "aarch64-linux";
          modules = [
            ./PowerFlow
            apple-silicon-support.nixosModules.apple-silicon-support
            home-manager-unstable.nixosModules.home-manager
            {
              imports = [ ./PowerFlow/users/home-manager.nix ];
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.useGlobalPkgs = true;
            }
          ];
          specialArgs = { inherit inputs; };
        };
        BlizzardVPS = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./BlizzardVPS/configuration.nix
          ];
          specialArgs = { inherit inputs; };
        };
      };
    };
}
