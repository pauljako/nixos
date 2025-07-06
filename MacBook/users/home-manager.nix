{inputs, ...}: {
  home-manager.backupFileExtension = "backup";
  home-manager.users.pauljako = import ./pauljako;

  nixpkgs.overlays = [
    (final: prev: {
      unstable = import inputs.nixpkgs-unstable {
        system = prev.system;
      };
    })
    (final: prev: {
      stable = import inputs.nixpkgs {
        system = prev.system;
      };
    })
    (final: prev: {
      unstable-fixed = import inputs.nixpkgs-unstable-fixed {
        system = prev.system;
      };
    })
  ];
}
