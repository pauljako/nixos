{
  # rtkit is optional but recommended
  security.rtkit.enable = true;

  # Enable polkit
  security.polkit.enable = true;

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
}
