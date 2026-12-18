{
  lib,
  options,
  pkgs,
  self,
  ...
}: let
  inherit (lib.options) mkOption;
  inherit (lib.trivial) importJSON;
  inherit (lib.modules) importApply;
in {
  imports = [
    (importApply (self.inputs.catppuccin + "/modules/global.nix") {
      catppuccinModules =
        [./limine.nix ./tty.nix]
        ++ (["plymouth" "sddm"] |> map (m: self.inputs.catppuccin + "/modules/nixos/${m}.nix"));
    })
  ];

  options.catppuccin.palette = mkOption {
    description = "Global Catppuccin palette";
    inherit (pkgs.formats.json {}) type;
    readOnly = true;
  };

  config.catppuccin = {
    sources.firefox = options.catppuccin.sources.default.firefox.overrideAttrs {
      patches = [./../../../res/catppuccin/firefox-write-themes-to-json.patch];
      installPhase = ''mkdir -p $out; mv themes/* $out'';
    };
    palette = importJSON ./../../../res/catppuccin/palette.json;
  };
}
