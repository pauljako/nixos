{
  pkgs,
  lib,
  config,
  ...
}: {
  # We have to do it that way because qtile-bonsai is'nt in stable yet

  environment.systemPackages = [
    lib.mkIf
    (config.customization.windowManager == "qtile")
    (pkgs.unstable.python3.pkgs.qtile.override {
      extraPackages = [
        pkgs.unstable.python3.pkgs.qtile-extras
        pkgs.unstable.python3.pkgs.qtile-bonsai
      ];
    })
  ];
}
