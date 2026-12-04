{ pkgs, ... }: {
  services.smartd = {
    enable = true;
    autodetect = true;
  };

  environment.systemPackages = [ pkgs.smartmontools ];
}

