{pkgs, ...}: {
  nixpkgs.config.allowUnfree = true;

  programs.zsh.enable = true;

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
    ];
  };

  programs.gpu-screen-recorder = {
    enable = false;
    ui.enable = false; # For overlay
  };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  environment.systemPackages = with pkgs; [
    vim
    sbctl
    # gpu-screen-recorder-gtk    #'deprecated' GTK interface
    # libvirt
  ];
}
