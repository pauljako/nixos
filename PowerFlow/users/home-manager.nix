let
  home-manager = builtins.fetchGit "https://github.com/nix-community/home-manager.git";
in {
  imports = [
    (import "${home-manager}/nixos")
  ];

  home-manager.users.pauljako = import ./pauljako.nix;
}
