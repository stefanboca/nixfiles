{
  buildGoModule,
  fetchFromTangled,
  lib,
  gitMinimal,
  nix-update-script,
}:
buildGoModule (finalAttrs: {
  pname = "git-credential-tangled";
  version = "0-unstable-2026-11-05";

  src = fetchFromTangled {
    did = "did:plc:fkbmirokvgmwjijpi3ghqnpe";
    rev = "8e1a108ed958c8ef08ed0b61689eaf56071269d0";
    hash = "sha256-Tt2GIMxBkm1uWpxoIJjE6nXnuG4/aXDeFZvLoUowZzk=";
  };

  vendorHash = "sha256-LJiIEppjwVZqyPvZIP3djTDYTWmT1oGXr8jQKtSgldM=";

  env.CGO_ENABLED = 0;

  nativeCheckInputs = [gitMinimal];

  passthru.updateScript = nix-update-script {
    extraArgs = ["--flake" "--version=branch=main"];
  };

  meta = {
    homepage = "https://tangled.org/pds.dad/git-credential-tangled";
    description = "A git credential helper for pushing to a Tangled knot over HTTPS";
    maintainers = with lib.maintainers; [stefanboca];
    # license = lib.licenses.;
    mainProgram = "git-credential-tangled";
  };
})
