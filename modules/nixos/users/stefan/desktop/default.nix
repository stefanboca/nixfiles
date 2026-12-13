{
  config,
  lib,
  ...
}: let
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption;
in {
  imports = [
    # keep-sorted start
    ./fonts.nix
    ./mime.nix
    ./niri.nix
    # keep-sorted end
  ];

  options.stefan.desktop = {
    enable = mkEnableOption "stefan's desktop-related things";
  };

  config = mkIf config.stefan.desktop.enable {
    programs.dconf.enable = true;
  };
}
