{
  pkgs,
  osConfig,
  lib,
  inputs,
  ...
}:
lib.mkMerge [
  {
    gtk.enable = true;

    gtk.gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk.font = {
      package = pkgs.nerd-fonts.jetbrains-mono;
      name = "JetBrainsMonoNerdFont";
    };
  }
  (lib.mkIf
    (osConfig.parsedCustomization.windowManager.isBarebones)
    {
      home.pointerCursor = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
        gtk.enable = true;
        size = 24;
      };

      gtk.theme = {
        package = pkgs.mint-themes;
        name = "Mint-Y-Blue";
      };

      gtk.iconTheme = {
        package = pkgs.mint-y-icons;
        name = "Mint-Y-Blue";
      };

      qt.enable = true;

      qt.style.name = "kvantum";

      programs.kitty = {
        enable = true;
        font.name = "JetBrainsMono Nerd Font";
        settings = {
          shell = "${inputs.nixpkgs-unstable.legacyPackages.${pkgs.system}.zellij}/bin/zellij -l welcome";

          background = "#161821";
          foreground = "#c6c8d1";

          selection_background = "#1e2132";
          selection_foreground = "#c6c8d1";

          cursor = "#d2d4de";

          # black
          color0 = "#161821";
          color8 = "#6b7089";

          # red
          color1 = "#e27878";
          color9 = "#e98989";

          # green
          color2 = "#b4be82";
          color10 = "#c0ca8e";

          # yellow/orange
          color3 = "#e2a478";
          color11 = "#e9b189";

          # blue
          color4 = "#84a0c6";
          color12 = "#91acd1";

          # magenta/purple
          color5 = "#a093c7";
          color13 = "#ada0d3";

          # cyan
          color6 = "#89b8c2";
          color14 = "#95c4ce";

          # white
          color7 = "#c6c8d1";
          color15 = "#d2d4de";

          # tab bar
          active_tab_foreground = "#161821";
          active_tab_background = "#84a0c6";
          inactive_tab_foreground = "#d2d4de";
          inactive_tab_background = "#353a50";
          tab_bar_background = "#0f1117";

          background_opacity = "0.9";
        };
      };

      services.mako = {
        enable = true;
        settings = {
          default-timeout = 5000;
          font = "JetBrainsMonoNerdFont";
          border-radius = 10;
          border-color = "#84A0C6";
          background-color = "#2E313F";
        };
      };
    })
]
