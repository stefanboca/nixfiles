{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

    # keep-sorted start block=yes newline_separated=yes
    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    firefox-nightly = {
      url = "github:nix-community/flake-firefox-nightly";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-compat.follows = "";
      };
    };

    ghostty = {
      url = "github:ghostty-org/ghostty/tip";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-compat.follows = "";
        home-manager.follows = "";
      };
    };

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hjem-rum = {
      url = "github:snugnug/hjem-rum";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        hjem.follows = "hjem";
      };
    };

    niri = {
      url = "github:niri-wm/niri";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware.url = "github:NixOS/nixos-hardware";

    noctalia-shell = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    secrets.url = "git+https://github.com/stefanboca/nixfiles-secrets";

    snv = {
      url = "github:stefanboca/nvim";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        fenix.follows = "fenix";
        treefmt-nix.follows = "";
      };
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      flake = false;
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    xwayland-satellite = {
      url = "github:Supreeeme/xwayland-satellite";
      inputs.rust-overlay.follows = "";
    };

    zed-editor = {
      url = "github:zed-industries/zed?ref=v1.2.x";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zotero-server-nix = {
      url = "git+https://forgejo.cauchy.local/stefanboca/zotero-server-nix.git";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
      };
    };
    # keep-sorted end
  };

  outputs = {
    self,
    nixpkgs,
    treefmt-nix,
    ...
  } @ inputs: let
    inherit (builtins) attrValues;
    inherit (nixpkgs) lib;
    inherit (lib.attrsets) filterAttrs genAttrs mapAttrs' nameValuePair;

    systems = ["x86_64-linux" "aarch64-linux"];
    forAllSystems = genAttrs systems;
    nixpkgsFor = forAllSystems (system:
      import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = removeAttrs self.overlays ["default"] |> attrValues;
      });
    treefmtFor = forAllSystems (system: treefmt-nix.lib.evalModule nixpkgsFor.${system} ./treefmt.nix);
  in {
    nixosConfigurations = import ./hosts {inherit inputs lib self;};
    hjemModules = import ./modules/hjem;
    nixosModules = import ./modules/nixos;

    packages = forAllSystems (system: import ./pkgs nixpkgsFor.${system});
    overlays = import ./overlays.nix inputs;

    devShells = forAllSystems (system: import ./dev-shells.nix nixpkgsFor.${system});
    templates = import ./templates;

    formatter = forAllSystems (system: treefmtFor.${system}.config.build.wrapper);

    checks = forAllSystems (system: let
      nixosMachines =
        self.nixosConfigurations
        |> filterAttrs (_: c: c.pkgs.stdenv.hostPlatform.system == system)
        |> mapAttrs' (n: c: nameValuePair "nixos-${n}" c.config.system.build.toplevel);
      packages = mapAttrs' (n: nameValuePair "package-${n}") self.packages.${system};
      devShells = mapAttrs' (n: nameValuePair "devShell-${n}") self.devShells.${system};
      formatting = {formatting = treefmtFor.${system}.config.build.check self;};
    in
      nixosMachines // packages // devShells // formatting);
  };

  nixConfig = {
    allow-import-from-derivation = false;
    extra-substituters = ["https://nix-community.cachix.org"];
    extra-trusted-public-keys = ["nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="];
    extra-experimental-features = ["pipe-operators"];
  };
}
