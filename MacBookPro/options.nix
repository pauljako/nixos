{
  lib,
  config,
  ...
}: {
  options.customization = {
    windowManager = lib.mkOption {
      default = "swayfx";
      example = "kde";
      description = "The WM or DE to use. Possible values: sway, swayfx, kde, qtile";
      type = lib.types.nullOr lib.types.str;
    };
    gaming = lib.mkOption {
      default = false;
      example = true;
      description = "Whether to install Steam and some other Games";
      type = lib.types.bool;
    };
  };

  options.parsedCustomization = {
    windowManager = {
      isBarebones = lib.mkOption {
        default = config.customization.windowManager != "kde";
        description = "Whether additional WM Configuration like the Cursor Theme is required";
        type = lib.types.bool;
      };
      enabled = lib.mkOption {
        default = config.customization.windowManager != null;
        type = lib.types.bool;
        description = "Whether there is a Graphical Environment is set up";
      };
      isSway = lib.mkOption {
        default = config.customization.windowManager == "sway" || config.customization.windowManager == "swayfx";
        type = lib.types.bool;
        description = "Whether Sway or a Sway fork is used";
      };
      displayManager = lib.mkOption {
        default =
          if (config.customization.windowManager == "kde")
          then "sddm"
          else "regreet";
        type = lib.types.str;
        description = "The Display Manager in use. Can be sddm or regreet";
      };
    };
  };
}
