{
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

  services.pcscd.enable = true;
  hardware.gpgSmartcards.enable = true;
}
