{
  config,
  lib,
  ...
}: let
  inherit (lib.strings) makeSearchPath;

  makePluginPath = format: (makeSearchPath format [
    "/run/current-system/sw/lib"
    "/etc/profiles/per-user/stefan/lib"
  ]);

  cacheDir = config.xdg.cache.directory;
  configDir = config.xdg.config.directory;
  dataDir = config.xdg.data.directory;
  stateDir = config.xdg.state.directory;
in {
  environment.sessionVariables = {
    # xdg dirs
    # keep-sorted start
    CARGO_HOME = "${dataDir}/cargo";
    GNUPGHOME = "${dataDir}/gnupg";
    HISTFILE = "${stateDir}/bash_history";
    JUPYTER_CONFIG_DIR = "${configDir}/jupyter";
    NIX_PACKAGE_SEARCH_CACHE_FOLDER_ABSOLUTE_PATH = "${cacheDir}/nix-package-search";
    NODE_REPL_HISTORY = "${dataDir}/node_repl_history";
    NPM_CONFIG_CACHE = "${cacheDir}/npm";
    NPM_CONFIG_PREFIX = "${dataDir}/npm";
    PLATFORMIO_CORE_DIR = "${dataDir}/platformio";
    PYTHON_HISTORY = "${stateDir}/python_history";
    RAD_HOME = "${dataDir}/radicle";
    RUSTUP_HOME = "${dataDir}/rust";
    SQLITE_HISTORY = "${stateDir}/sqlite_history";
    WINEPREFIX = "${dataDir}/wine";
    _JAVA_OPTIONS = "-Djava.util.prefs.userRoot=${dataDir}/java";
    # keep-sorted end

    # audio plugin search paths
    # keep-sorted start
    CLAP_PATH = makePluginPath "clap";
    DSSI_PATH = makePluginPath "dssi";
    LADSPA_PATH = makePluginPath "ladspa";
    LV2_PATH = makePluginPath "lv2";
    LXVST_PATH = makePluginPath "lxvst";
    VST3_PATH = makePluginPath "vst3";
    VST_PATH = makePluginPath "vst";
    # keep-sorted end
  };

  xdg.config.files."go/env".text = ''
    GOPATH=${config.xdg.data.directory}/go;
  '';

  rum.misc.gtk.gtk2Location = ".config/gtk-2.0/gtkrc";
}
