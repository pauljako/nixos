{
  pkgs,
  inputs,
  ...
}: {
  home.packages = [
    (inputs.zen-browser-unstable.packages.${pkgs.system}.zen-browser.overrideAttrs
      (old: {
        buildCommand =
          old.buildCommand
          + ''
            cat ${pkgs.widevine-installer}/conf/gmpwidevine.js >> "$out/lib/zen-${inputs.zen-browser-unstable.packages.${pkgs.system}.zen-browser.version}/mozilla.cfg"

               	wrapProgram "$oldExe" \
            	--set MOZ_GMP_PATH "${pkgs.widevine}/gmp-widevinecdm/system-installed"
          '';
      }))
  ];

  home.sessionVariables.MOZ_GMP_PATH = "${pkgs.widevine}/gmp-widevinecdm/system-installed";
}
