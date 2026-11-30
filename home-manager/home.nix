{
  config,
  pkgs,
  nix-index-database,
  ...
}: {
  imports = [
    nix-index-database.homeModules.nix-index
    ./modules/packages.nix
    ./modules/zsh-conf.nix
    ./modules/gtk.nix
    ./modules/git.nix
    ./modules/vicinae.nix
    ./modules/compositors.nix
    ./modules/apps.nix
    ./modules/zen-browser.nix
    ./modules/matugen.nix
  ];

  home.username = "caveman";
  home.homeDirectory = "/home/caveman";
  home.stateVersion = "26.05";
  nixpkgs.config.allowUnfree = true;

  xdg.enable = true;

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };

  xdg.dataFile."fonts/home-manager" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/assets/fonts";
    force = true;
  };

  home.file = {
    ".config/quickshell/.current_theme" = {
      text = "monochrome\n";
      force = true;
    };
    ".local/bin/opacity-mode" = {
      source = ./scripts/opacity-mode;
      executable = true;
      force = true;
    };
    "Pictures/Wallpapers" = {
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/assets/walls";
      force = true;
    };
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig";
    OPENSSL_DIR = "${pkgs.openssl.dev}";
    OPENSSL_LIB_DIR = "${pkgs.openssl.out}/lib";
  };

  home.backupFileExtension = "backup";

  programs.home-manager.enable = true;
  programs.nix-index-database.comma.enable = true;
  programs.nix-index = {
    enable = true;
    enableZshIntegration = true;
  };
}
