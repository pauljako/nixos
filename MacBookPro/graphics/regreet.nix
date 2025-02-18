{pkgs, ...}: {
  # Display Manager
  programs.regreet = {
    enable = true;
    theme = {
      package = pkgs.mint-themes;
      name = "Mint-Y-Blue";
    };
    iconTheme = {
      package = pkgs.mint-y-icons;
      name = "Mint-Y-Blue";
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
    font = {
      package = pkgs.nerdfonts.override {fonts = ["JetBrainsMono"];};
      name = "JetBrainsMonoNerdFont";
    };
  };
}
