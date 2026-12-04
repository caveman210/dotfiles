{pkgs, ...}: {
  virtualisation = {
    containers = {
      enable = false;
      registries.settings = {
        "unqualified-search-registries" = ["docker.io"];
      };
    };

    waydroid = {
      enable = false;
      package = pkgs.waydroid-nftables;
    };

    podman = {
      enable = false;
      dockerCompat = false;
    };

    libvirtd = {
      enable = false;
    };
  };
}
