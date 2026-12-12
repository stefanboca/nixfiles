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
    ./rust.nix
    # keep-sorted end
  ];

  options.stefan.dev = {
    enable = mkEnableOption "stefan's dev tools";
  };

  config = mkIf config.stefan.dev.enable {
    packages = with pkgs; [
      # keep-sorted start
      cmakeCurses
      elan # lean4
      emmylua-check
      koto
      ninja
      sqruff
      typst
      typstyle
      uv
      zig
      zizmor # github actions static analysis tool
      # keep-sorted end
    ];
  };
}
