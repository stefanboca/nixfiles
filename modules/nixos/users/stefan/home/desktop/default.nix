{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption;
in {
  imports = [
    # keep-sorted start
    ./firefox.nix
    ./ghostty.nix
    ./niri.nix
    # keep-sorted end
  ];

  options.stefan.desktop = {
    enable = mkEnableOption "stefan's desktop-related things";
  };

  config = mkIf config.stefan.desktop.enable {
    programs = {
      spicetify = {
        enable = true;
        wayland = true;
        windowManagerPatch = true;
        enabledExtensions = with pkgs.spicePkgs.extensions; [
          adblockify
          bookmark
        ];
      };

      vesktop = {
        enable = true;
        package = pkgs.vesktop.override {
          withMiddleClickScroll = true;
          withSystemVencord = false;
        };
      };
    };

    misc.dconf = {
      enable = true;
      settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
    };

    rum.misc.gtk = {
      enable = true;
      settings.application-prefer-dark-theme = true;
    };
  };
}
