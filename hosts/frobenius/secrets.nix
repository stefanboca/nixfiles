{
  config,
  self,
  ...
}: {
  security = {
    nix-secrets = {
      enable = true;
      storage = self.inputs.secrets.outPath;
      identityPaths = ["/var/lib/nix-secrets/identities.txt"];

      secrets = {
        "machines/frobenius/stefan-pw" = {
          neededForUsers = true;
          recipients = ["stefan-master-key" "frobenius"];
        };
      };
    };

    pki.certificateFiles = [(self.inputs.secrets + "/certs/universe-root.crt")];
  };

  users.users = {
    root.hashedPassword = "!";
    stefan.hashedPasswordFile = config.security.nix-secrets.secrets."machines/frobenius/stefan-pw".path;
  };
}
