{self, ...}: {
  imports = [
    # keep-sorted start
    ./desktop
    ./dev
    ./env.nix
    ./shell
    # keep-sorted end
  ];

  files = {
    ".ssh/id_ed25519.pub".source = self.inputs.secrets + "/users/stefan/id_ed25519.pub";
    ".ssh/id_ed25519_git.pub".source = self.inputs.secrets + "/users/stefan/id_ed25519_git.pub";
  };

  stefan.shell.vcs.signingKeyFile = self.inputs.secrets + "/users/stefan/id_ed25519_git.pub";

  catppuccin = {
    misc.cursors = {
      enable = true;
      integrations = {
        gtk.enable = true;
        niri.enable = true;
      };
    };
    programs = {
      eza.enable = true;
      spicetify.enable = true;
    };
  };
}
