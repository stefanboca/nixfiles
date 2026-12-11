{
  buildGo127Module,
  fetchFromTangled,
  gitMinimal,
  installShellFiles,
  lib,
  nix-update-script,
  openssh,
  stdenv,
}:
buildGo127Module (finalAttrs: {
  pname = "tg";
  version = "0.11.0";

  src = fetchFromTangled {
    did = "did:plc:g5uweck3xar3m745g43giuhr";
    tag = "v${finalAttrs.version}";
    hash = "sha256-f9jfk1e7V4NRlfeh3KVgtbYdK++hQA72FmeQJMlBLTc=";
  };

  vendorHash = "sha256-HIQqni/wo3yUtgX6H4ELjDkmuUMlYuU2E8olq4kFXGc=";

  subPackages = ["cmd/tg"];
  ldflags = ["-s" "-w"];

  env.CGO_ENABLED = 0;

  nativeBuildInputs = [installShellFiles];
  nativeCheckInputs = [gitMinimal openssh];

  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    manPageDir=$(mktemp -d)
    $out/bin/tg man "$manPageDir"
    installManPage "$manPageDir"/*

    installShellCompletion --cmd tg \
      --bash <($out/bin/tg completion bash) \
      --fish <($out/bin/tg completion fish) \
      --zsh <($out/bin/tg completion zsh)
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = ["--flake"];
  };

  meta = {
    homepage = "https://tangled.org/aly.gg/tg";
    description = "An unofficial terminal client for Tangled, optimized for humans and agents";
    maintainers = with lib.maintainers; [stefanboca];
    license = lib.licenses.gpl3Plus;
    mainProgram = "tg";
    platforms = lib.platforms.unix;
  };
})
