{
  config,
  lib,
  ...
}: let
  inherit (lib.modules) mkAfter mkBefore mkIf mkMerge;
in {
  config = mkIf config.stefan.shell.enable {
    programs.ssh = {
      enable = true;
      settings = mkMerge [
        (mkBefore ''
          Include config.d/*
        '')
        (mkAfter ''
          Host *
            # keep-sorted start
            AddKeysToAgent yes
            BatchMode no
            CheckHostIp yes
            ControlPath ~/.ssh/control-%r@%h:%p
            ControlPersist 3s
            ForwardAgent no
            IdentitiesOnly yes
            KbdInteractiveAuthentication no
            PasswordAuthentication no
            PubkeyAuthentication no
            StrictHostKeyChecking ask
            UpdateHostKeys yes
            VisualHostKey yes
            # keep-sorted end
        '')
      ];
    };
  };
}
