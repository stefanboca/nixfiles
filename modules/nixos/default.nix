{
  # keep-sorted start block=yes
  catppuccin = {...}: {
    imports = [./catppuccin];
    _class = "nixos";
  };
  presets = {lib, ...}: {
    imports = lib.filesystem.listFilesRecursive ./presets;
    _class = "nixos";
  };
  user-stefan = {
    imports = [./users/stefan];
    _class = "nixos";
  };
  # keep-sorted end
}
