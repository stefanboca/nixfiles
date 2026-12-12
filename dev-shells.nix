pkgs: {
  default = pkgs.mkShellNoCC {
    packages = with pkgs; [
      # keep-sorted start
      age
      bat
      disko
      eza
      fd
      fish
      fzf
      gh
      git
      gnupg
      home-manager
      nh
      nix
      nix-secrets
      parted
      ripgrep
      sbctl
      vim
      # keep-sorted end
    ];

    env.NIX_CONFIG = "extra-experimental-features = nix-command flakes pipe-operators";
  };
}
