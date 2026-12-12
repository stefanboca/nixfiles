{
  # keep-sorted start block=yes
  catppuccin = {
    imports = [./catppuccin];
    _class = "hjem";
  };
  default = {
    imports = [
      # keep-sorted start
      ./misc
      ./programs
      ./services
      # keep-sorted end
    ];
    _class = "hjem";
  };
  # keep-sorted end
}
