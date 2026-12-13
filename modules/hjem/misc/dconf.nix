{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.generators) toDconfINI;
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.types) attrs;

  cfg = config.misc.dconf;
  settingsFile = pkgs.writeText "hjem-dconf-settings.ini" (toDconfINI cfg.settings);
in {
  options.misc.dconf = {
    enable = mkEnableOption "loading dconf settings into the user database";

    settings = mkOption {
      type = attrs;
      default = {};
      description = "dconf values to apply when the user service starts.";
    };
  };

  config = mkIf (cfg.enable && cfg.settings != {}) {
    systemd.services.hjem-dconf = {
      description = "Apply Hjem dconf settings";
      wantedBy = ["default.target"];
      requires = ["dbus.socket"];
      after = ["dbus.socket"];
      restartTriggers = [settingsFile];

      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = "${getExe pkgs.dconf} load /";
        StandardInput = "file:${settingsFile}";
      };
    };
  };
}
