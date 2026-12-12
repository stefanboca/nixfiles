{
  lib,
  self,
}: {
  frobenius = lib.nixosSystem {
    specialArgs = {inherit self;};
    modules = [
      ./frobenius
      self.nixosModules.user-stefan

      self.inputs.nix-secrets.nixosModules.default
      self.inputs.disko.nixosModules.disko
      self.inputs.hjem.nixosModules.default

      self.inputs.nixos-hardware.nixosModules.asus-battery
      self.inputs.nixos-hardware.nixosModules.common-cpu-intel
      self.inputs.nixos-hardware.nixosModules.common-gpu-nvidia
      self.inputs.nixos-hardware.nixosModules.common-pc-ssd
    ];
  };

  vm = lib.nixosSystem {
    specialArgs = {inherit self;};
    modules = [./vm];
  };
}
