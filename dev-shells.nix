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
      parted
      ripgrep
      sbctl
      snv
      # keep-sorted end
    ];

    env.NIX_CONFIG = "experimental-features = nix-command flakes";

    shellHook = ''
      exec fish
    '';
  };
}
