{...}: {
  programs.zathura = {
    enable = true;
    options = {
      default-bg = "#000000";
      statusbar-bg = "#0a0a0a";
      statusbar-fg = "#e6e6e6";
      inputbar-bg = "#0a0a0a";
      inputbar-fg = "#e6e6e6";
      recolor = true;
      recolor-lightcolor = "#000000";
      recolor-darkcolor = "#e6e6e6";
    };
  };

  # Keep full original kitty.conf settings; opacity.conf is managed by opacity-mode
  xdg.configFile = {
    "kitty/kitty.conf" = {
      source = ../dots/kitty/kitty.conf;
      force = true;
    };
    "kitty/plugins/tab-switcher" = {
      source = ../dots/kitty/plugins/tab-switcher;
      executable = true;
      force = true;
    };

    # Yazi (theme.toml is managed by matugen)
    "yazi/yazi.toml" = {
      source = ../dots/yazi/yazi.toml;
      force = true;
    };
    "yazi/keymaps.toml" = {
      source = ../dots/yazi/keymaps.toml;
      force = true;
    };

    # Btop (themes/matugen.theme is managed by matugen)
    "btop/btop.conf" = {
      source = ../dots/btop/btop.conf;
      force = true;
    };

    # Bat theme
    "bat/themes/ansi.tmTheme" = {
      source = ../dots/bat/themes/ansi.tmTheme;
      force = true;
    };

    # Cava shaders & themes (cava/config is managed by matugen)
    "cava/shaders" = {
      source = ../dots/cava/shaders;
      force = true;
    };
    "cava/themes" = {
      source = ../dots/cava/themes;
      force = true;
    };

    # Autostart desktop entries
    "autostart/com.stremio.service.desktop" = {
      source = ../dots/autostart/com.stremio.service.desktop;
      force = true;
    };
    "autostart/gammastep-indicator.desktop" = {
      source = ../dots/autostart/gammastep-indicator.desktop;
      force = true;
    };
    "autostart/zapfast.desktop" = {
      source = ../dots/autostart/zapfast.desktop;
      force = true;
    };
  };
}
