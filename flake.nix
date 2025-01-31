{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
  };

  outputs = { self, nixpkgs, ... }@inputs: {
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
      PowerFlow = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          ./PowerFlow/configuration.nix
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
