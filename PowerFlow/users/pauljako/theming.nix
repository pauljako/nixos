{pkgs, ...}: {
  home.pointerCursor = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    gtk.enable = true;
    size = 24;
  };

  gtk.enable = true;

  gtk.theme = {
    package = pkgs.mint-themes;
    name = "Mint-Y-Dark-Blue";
  };

  gtk.iconTheme = {
    package = pkgs.mint-y-icons;
    name = "Mint-Y-Blue";
  };

  gtk.gtk3.extraConfig = {
    gtk-application-prefer-dark-theme = 1;
  };

  gtk.gtk4.extraConfig = {
    gtk-application-prefer-dark-theme = 1;
  };

  gtk.gtk2.extraConfig = "gtk-application-prefer-dark-theme=1";

  gtk.font = {
    name = "JetBrainsMonoNerdFont";
  };

  fonts.fontconfig.enable = true;

  qt.enable = true;

  qt.style.name = "kvantum";

  programs.alacritty = {
    enable = true;
    settings = {
      font = {
        normal = {
          family = "JetBrainsMonoNerdFont";
        };
      };
      window = {
        opacity = 0.9;
      };
    };
  };

  services.mako = {
    enable = true;
    defaultTimeout = 5000;
    font = "JetBrainsMonoNerdFont";
  };
}
