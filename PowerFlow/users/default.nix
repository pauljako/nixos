{pkgs, ...}: {
  imports = [
    ./home-manager.nix
  ];
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.pauljako = {
    isNormalUser = true;
    description = "Paul Fey";
    extraGroups = ["networkmanager" "wheel" "input" "libvirtd" "docker"];
    shell = pkgs.zsh;
  };
}
