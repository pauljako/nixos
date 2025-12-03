{pkgs, ...}: {
  # Display Manager
  programs.regreet = {
    enable = true;
    theme = {
      package = pkgs.mint-themes;
      name = "Mint-Y-Dark-Teal";
    };
    iconTheme = {
      package = pkgs.mint-y-icons;
      name = "Mint-Y-Teal";
    };
    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
    };
    font = {
      package = pkgs.nerd-fonts.jetbrains-mono;
      name = "JetBrainsMonoNerdFont";
    };
  };
}
