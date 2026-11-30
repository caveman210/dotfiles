{pkgs, ...}: {
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # jack.enable = true;
    wireplumber.enable = true;
  };
  environment.systemPackages = with pkgs; [
    (pkgs.writeShellScriptBin "qjackctl" ''
      exec ${pkgs.pipewire.jack}/bin/pw-jack ${pkgs.qjackctl}/bin/qjackctl "$@"
    '')
  ];
}
