{
  lib,
  pkgs,
  ...
}: let
  inherit (lib.modules) mkAfter;

  niriConfigFile =
    pkgs.writeText "niri-laptop.kdl"
    # kdl
    ''
      output "Samsung Display Corp. 0x4190 Unknown" {
        scale 1.25
        focus-at-startup
        position x=0 y=0
        mode "2800x1800@120.001"
      }
      output "BOE 0x0A8D Unknown" {
        scale 1.25
        position x=0 y=1440
        mode "2880x864@60.008"
        variable-refresh-rate
      }
      input {
        tablet {
          map-to-output "Samsung Display Corp. 0x4190 Unknown"
        }
        touch {
          map-to-output "Samsung Display Corp. 0x4190 Unknown"
        }
      }
    '';
in {
  stefan = {
    desktop = {
      enable = true;
      niri.enable = true;
    };
    dev.enable = true;
  };

  packages = with pkgs; [
    # keep-sorted start block=yes
    (zotero.withConfig {baseUri = "https://zotero.cauchy.local";})
    ardour
    attic-client
    bazel-buildtools
    bazel_9
    beets
    bitwarden-desktop
    blender
    bubblewrap
    calf
    calfnxt
    caps
    chow-phaser
    chow-tape-model
    chromium
    codex
    crosspipe
    dexed
    discord
    dragonfly-reverb
    easyeffects
    esphome
    esphome-device-builder
    fluent-reader
    freecad
    geogebra6
    gnome-decoder
    gnome-pomodoro
    helm
    hydra-check
    imv
    kicad
    libreoffice
    lsp-plugins
    miro
    nicotine-plus
    nix-update
    nixpkgs-review
    noise-repellent
    odin2
    pi-coding-agent
    podman-compose
    prusa-slicer
    # radicle-desktop
    radicle-node
    # radicle-tui
    rnnoise-plugin
    rnote
    signal-desktop
    simple-scan
    surge-xt
    system-config-printer
    telegram-desktop
    vital
    waydroid-helper
    wild
    zulip
    zynaddsubfx
    # keep-sorted end
  ];

  misc.dconf.settings."org/gnome/desktop/peripherals/touchscreens/04f3:2f2a".output = ["BOE" "0x0a8d" "0x00000000"];

  services = {
    rbw = {
      enable = true;
      settings = {
        email = "stefan.boca@cauchy.local";
        base_url = "https://vaultwarden.cauchy.local";
        lock_timeout = 60 * 60 * 24; # 1 day
        sync_interval = 60 * 60; # 1 hour
      };
      integrations.fish.enable = true;
    };
  };

  programs.zed-editor = {
    enable = true;
    extraPackages = with pkgs; [
      # keep-sorted start block=yes
      (pkgs.runCommand "codelldb" {} ''
        ln -s "${vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb" $out
      '')
      alejandra
      bash-language-server
      clang-tools
      codex-acp
      docker-language-server
      emmet-language-server
      emmylua-ls
      eslint
      gopls
      harper
      jdt-language-server
      just-lsp
      keep-sorted
      lldb
      lua-language-server
      mesonlsp
      muon
      neocmakelsp
      nil
      nixd
      nixfmt
      package-version-server
      phpactor
      prettier
      python3Packages.debugpy
      ruff
      rust-analyzer-nightly
      sqruff
      starpls
      tailwindcss-language-server
      tinymist
      tombi
      ts_query_ls
      ty
      typescript-language-server
      vscode-langservers-extracted
      wgsl-analyzer
      yaml-language-server
      # keep-sorted end
    ];
  };

  rum.desktops.niri = {
    config =
      mkAfter
      # kdl
      ''
        include "${niriConfigFile}"
        include optional=true "dev.kdl"

      '';
    binds = {
      "XF86DisplayToggle" = {
        spawn = ["toggle-screenpad-backlight"];
        parameters.allow-when-locked = true;
      };
      "XF86Launch1" = {
        spawn = ["noctalia" "media" "toggle"];
        parameters.allow-when-locked = true;
      };
      "Mod+XF86Display".action = "focus-monitor-next";
      "Mod+Shift+XF86Display".action = "move-window-to-monitor-next";
      "Mod+Ctrl+XF86Display".action = "move-workspace-to-monitor-next";
      "XF86Display".action = "focus-monitor-previous";
      "Shift+XF86Display".action = "move-window-to-monitor-previous";
      "Ctrl+XF86Display".action = "move-workspace-to-monitor-previous";
    };
  };
}
