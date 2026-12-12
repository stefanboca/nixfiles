{
  pkgs,
  self,
  ...
}: {
  imports = [
    self.nixosModules.catppuccin
    self.nixosModules.extensions
    self.nixosModules.presets
    ./desktop
  ];

  users.users.stefan = {
    description = "Stefan Boca";
    isNormalUser = true;
    shell = pkgs.fish;
    autoSubUidGidRange = true;
    extraGroups = [
      # keep-sorted start
      "audio"
      "dialout"
      "docker"
      "lp"
      "networkmanager"
      "podman"
      "scanner"
      "video"
      "virtualbox"
      "wheel"
      "wireshark"
      # keep-sorted end
    ];
  };

  hjem = {
    specialArgs = {inherit self;};
    clobberByDefault = true;

    users.stefan = {
      enable = true;
      imports = [
        self.inputs.hjem-rum.hjemModules.default
        self.inputs.nix-secrets.default

        self.hjemModules.default
        self.hjemModules.catppuccin

        ./home
      ];
    };
  };
}
