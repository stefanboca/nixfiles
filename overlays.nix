self: {
  default = final: _prev: import ./pkgs final;

  firefox-nightly = final: prev: {
    inherit (self.inputs.firefox-nightly.overlays.default final prev) firefox-beta-bin firefox-devedition-bin firefox-esr-bin firefox-nightly-bin;
  };

  spicetify = final: _prev: {
    spicePkgs = import (self.inputs.spicetify-nix + "/pkgs") final;
  };

  nix-secrets = final: _prev: {
    nix-secrets-unwrapped = final.callPackage (self.inputs.nix-secrets + "/packages/nix-secrets-unwrapped.nix") {};
    nix-secrets-activate-unwrapped = final.callPackage (self.inputs.nix-secrets + "/packages/nix-secrets-activate-unwrapped.nix") {};

    nix-secrets = final.callPackage (self.inputs.nix-secrets + "/packages/nix-secrets.nix") {};
    nix-secrets-activate = final.callPackage (self.inputs.nix-secrets + "/packages/nix-secrets-activate.nix") {};
  };

  # keep-sorted start
  blink-cmp = self.inputs.snv.inputs.blink-cmp.overlays.default;
  blink-lib = self.inputs.snv.inputs.blink-lib.overlays.default;
  blink-pairs = self.inputs.snv.inputs.blink-pairs.overlays.default;
  fenix = self.inputs.fenix.overlays.default;
  ghostty = self.inputs.ghostty.overlays.default;
  neovim-nightly = self.inputs.snv.overlays.neovim-nightly;
  niri = self.inputs.niri.overlays.default;
  noctalia-shell = self.inputs.noctalia-shell.overlays.default;
  snv = self.inputs.snv.overlays.default;
  xwayland-satellite = self.inputs.xwayland-satellite.overlays.default;
  zotero-server-nix = self.inputs.zotero-server-nix.overlays.default;
  # keep-sorted end
}
