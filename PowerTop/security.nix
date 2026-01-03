{pkgs, ...}: let
  lockAllScript = pkgs.writeShellScriptBin "lock-all-screens" "${pkgs.sway}/bin/swaymsg -s /run/user/*/sway-ipc.*.sock exec '$lock'";
in {
  # rtkit is optional but recommended
  security.rtkit.enable = true;

  # Enable polkit
  security.polkit.enable = true;
  security.soteria.enable = true;
  programs.gnupg.agent.enable = true;

  # Doas is the new sh*t
  security.sudo.enable = false;
  security.doas = {
    enable = true;
    extraRules = [
      {
        groups = ["wheel"];
        persist = true;
        keepEnv = true;
      }
    ];
  };

  # Yubikey
  security.pam.u2f = {
    enable = true;
    settings.cue = true;
  };

  services.pcscd = {
    enable = true;
    plugins = with pkgs; [ccid];
  };
  hardware.gpgSmartcards.enable = true;

  # Lock Screen when Yubikey removed
  services.udev.extraRules = ''
    ACTION=="remove", ENV{ID_VENDOR}=="Yubico", ENV{ID_VENDOR_ID}=="1050", ENV{ID_MODEL_ID}=="0010|0111|0112|0113|0114|0115|0116|0401|0402|0403|0404|0405|0406|0407|0410", RUN+="${lockAllScript}/bin/lock-all-screens"
  '';
}
