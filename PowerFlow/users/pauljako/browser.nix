let
  zen-browser = builtins.getFlake "github:youwen5/zen-browser-flake";
in
  {
    inputs,
    pkgs,
    ...
  }: {
    nixpkgs.overlays = [
      (import ./widevine-overlay.nix)
    ];
    home.packages = [
      (zen-browser.packages.${pkgs.system}.zen-browser.overrideAttrs
        (old: {
          buildCommand =
            old.buildCommand
            + ''
              cat ${pkgs.widevine-installer}/conf/gmpwidevine.js >> "$out/lib/zen-${zen-browser.packages.${pkgs.system}.zen-browser.version}/mozilla.cfg"

                 	wrapProgram "$oldExe" \
              	--set MOZ_GMP_PATH "${pkgs.widevine}/gmp-widevinecdm/system-installed"
            '';
        }))
    ];

    home.sessionVariables.MOZ_GMP_PATH = "${pkgs.widevine}/gmp-widevinecdm/system-installed";
  }
