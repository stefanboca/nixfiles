{
  config,
  lib,
  pkgs,
  self,
  ...
}: let
  inherit (lib.modules) importApply mkIf;
  inherit (lib.options) mkOption;
  inherit (lib.types) submoduleWith;

  cfg = config.programs.spicetify;
in {
  options.programs.spicetify = mkOption {
    type = submoduleWith {
      specialArgs = {inherit pkgs;};
      modules = [
        (importApply (self.inputs.spicetify-nix + "/modules/options.nix") {packages = pkgs.spicePkgs;})
        (self.inputs.spicetify-nix + "/modules/linuxOpts.nix")
      ];
    };
    default = {};
  };

  config = mkIf cfg.enable {
    packages = cfg.createdPackages;

    warnings = map (warning: "programs.spicetify: ${warning}") cfg.warnings;
    assertions =
      map (assertion: {
        inherit (assertion) assertion;
        message = "programs.spicetify: ${assertion.message}";
      })
      cfg.assertions;
  };
}
