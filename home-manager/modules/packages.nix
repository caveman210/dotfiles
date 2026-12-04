{
  pkgs,
  antigravity,
  codex-desktop-linux,
  zapfast-wa,
  ...
}: {
  home.packages = with pkgs; [
    # System monitoring and hardware control
    brightnessctl
    wireplumber

    # Terminal utilities
    starship
    jq
    ripgrep
    fd
    bat
    p7zip
    wl-clipboard

    # TUI
    lazygit
    yazi
    cava
    vicinae
    gammastep

    # Desktop & Wayland utilities
    quickshell
    matugen
    imagemagick
    awww
    grim
    slurp
    wl-mirror
    feh
    nautilus
    hyprlock

    # Web browsers
    chromium

    # Media, streaming and gaming
    vlc
    stremio-service
    mpv
    gimp
    bottles

    # Torrenting and file sync
    qbittorrent
    syncthing

    # Development tools and build systems
    lmstudio
    neovim
    gcc
    gdb
    gnumake
    meson
    ninja
    openssl
    cmake
    pkg-config

    # Languages and package managers
    python3
    nodejs
    lua
    luarocks
    man-pages
    man-pages-posix

    # Productivity and document management
    obsidian
    libreoffice
    zathura

    # AI
    antigravity.packages.${pkgs.system}.google-antigravity-cli
    codex-desktop-linux.packages.${pkgs.system}.codex-desktop
    zapfast-wa.packages.${pkgs.system}.default
  ];
}
