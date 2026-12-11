pkgs: {
  # keep-sorted start block=yes newline_separated=yes
  asus-nb-wmi-kernel-module = pkgs.callPackage ./asus-nb-wmi-kernel-module {};

  calfnxt = pkgs.callPackage ./calfnxt {};

  git-credential-tangled = pkgs.callPackage ./git-credential-tangled {};

  tg = pkgs.callPackage ./tg {};
  # keep-sorted end
}
