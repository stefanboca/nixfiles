{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption mkOption mkPackageOption;

  json = pkgs.formats.json {};
  cfgFile = json.generate "vicinae-settings.json" cfg.settings;

  cfg = config.rum.programs.vicinae;
in {
  options.rum.programs.vicinae = {
    enable = mkEnableOption "vicinae";

    package = mkPackageOption pkgs "vicinae" {};

    settings = mkOption {
      inherit (json) type;
      default = {};
    };
  };

  config = mkIf cfg.enable {
    packages = [cfg.package];

    systemd.services.vicinae = {
      description = "Vicinae Server";
      documentation = ["https://docs.vicinae.com"];
      after = ["graphical-session.target"];
      partOf = ["graphical-session.target"];
      wantedBy = ["graphical-session.target"];
      restartTriggers = mkIf (cfg.settings != {}) [cfgFile];

      enableDefaultPath = false;

      environment.VICINAE_OVERRIDES = cfgFile;

      serviceConfig = {
        ExecStart = "${getExe cfg.package} server";
        Restart = "on-failure";
      };
    };
  };
}
