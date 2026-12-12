{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkIf;
in {
  config = mkIf config.stefan.shell.enable {
    packages = [pkgs.snv pkgs.snv.neovim-nightly-unwrapped];
    environment.sessionVariables = {
      EDITOR = "snv";
      VISUAL = "snv";
    };

    rum.programs.neovide = mkIf config.stefan.desktop.enable {
      enable = true;
      settings = {
        neovim-bin = getExe pkgs.snv;
        fork = true;
        frame = "none";
        title-hidden = true;

        font = {
          normal = [{family = "Lilex";} {family = "Symbols Nerd Font Mono";}];
          size = 10;
          features.Lilex = ["+cv09" "+cv10" "+cv11" "+ss01" "+ss03"];
        };
      };
    };
  };
}
