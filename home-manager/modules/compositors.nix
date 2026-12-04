{config, ...}: {
  xdg.configFile = {
    "niri/config.kdl".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/home-manager/dots/niri/config.kdl";

    "hypr/hyprland.lua" = {
      source = ../dots/hypr/hyprland.lua;
      force = true;
    };
    "hypr/hyprlock.conf".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/home-manager/dots/hypr/hyprlock.conf";
    "hypr/scripts/hyprlock-media.sh" = {
      source = ../dots/hypr/scripts/hyprlock-media.sh;
      executable = true;
      force = true;
    };
    "hypr/scripts/hyprlock-weather.sh" = {
      source = ../dots/hypr/scripts/hyprlock-weather.sh;
      executable = true;
      force = true;
    };
  };
}
