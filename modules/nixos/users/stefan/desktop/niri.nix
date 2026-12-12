{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkIf mkMerge;
  inherit (lib.options) mkEnableOption mkPackageOption;

  gnome-power-manager-patched = pkgs.symlinkJoin {
    name = "gnome-power-manager-patched";
    paths = [pkgs.gnome-power-manager];
    postBuild = ''
      rm $out/share/applications/org.gnome.PowerStats.desktop
      substitute {${pkgs.gnome-power-manager},$out}/share/applications/org.gnome.PowerStats.desktop \
        --replace-fail 'OnlyShowIn=GNOME;Unity;' ""
    '';
  };

  cfg = config.stefan.desktop.niri;
in {
  options.stefan.desktop.niri = {
    enable = mkEnableOption "stefan's niri config";

    xwayland-satellite.package = mkPackageOption pkgs "xwayland-satellite" {nullable = true;};
  };

  config = mkIf cfg.enable {
    environment.sessionVariables = {
      QT_QPA_PLATFORM = "wayland";
    };

    environment.systemPackages = mkMerge [
      (with pkgs; [
        adwaita-icon-theme
        baobab # disk usage analyzer
        decibels # audio player
        file-roller # archive-manager
        gnome-control-center # for niri global shortcuts
        gnome-calculator # calculator
        gnome-font-viewer # font viewer
        gnome-power-manager-patched # view battery and power statistics
        loupe # image viewer
        nautilus # file explorer
        playerctl # utility for controlling mpris media players
        totem # video player
        resources # system monitor

        (pkgs.onlyBin pkgs.networkmanagerapplet)
      ])
      (mkIf (cfg.xwayland-satellite.package != null) [cfg.xwayland-satellite.package])
    ];

    programs.niri.enable = true;

    fonts.enableDefaultPackages = true;

    services = {
      # keep-sorted start block=yes
      dbus.packages = with pkgs; [gnome-control-center];
      geoclue2.enable = true;
      gnome.sushi.enable = true; # quick previewer for nautilus
      gvfs.enable = true; # userspace virtual filesystem
      udisks2.enable = true; # dbus service for querying and manipulating storage devices
      # keep-sorted end
    };

    programs = {
      # keep-sorted start block=yes
      evince.enable = true; # document viewer
      gnome-disks.enable = true; # udisk frontend
      gpu-screen-recorder.enable = true; # for noctalia screen recording plugin
      seahorse.enable = true; # manager for gnome keyring
      ssh = {
        askPassword = "${pkgs.openssh-askpass}/libexec/gtk-ssh-askpass";
        enableAskPassword = true;
      };
      # keep-sorted end
    };

    xdg = {
      autostart.enable = true;
      icons.enable = true;
      menus.enable = true;
      mime.enable = true;
    };
  };
}
