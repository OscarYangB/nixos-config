{ config, pkgs, ... }:

{
  imports =
  [
    /etc/nixos/hardware-configuration.nix
  ];

  nix.nixPath = [
    "nixos-config=/home/oscar/.config/nixos/configuration.nix"
    "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
    "/nix/var/nix/profiles/per-user/root/channels"
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 0;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  
  time.timeZone = "America/Toronto";
  i18n.defaultLocale = "en_CA.UTF-8";

  users.users."oscar" = {
    isNormalUser = true;
    description = "Oscar Yang";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  nixpkgs.config.allowUnfree = true;

  console.font = "sun12x22";

  environment.systemPackages = with pkgs; [
    nps
    p7zip
    
    git
    clang
    gnumake
    cmake
    wget
    
    emacs-pgtk

    niri    
    alacritty
    fuzzel
    firefox

    blender
    gimp
    ffmpeg
    #reaper     Does not yet support wayland
    swayimg
    mpv
    imagemagick
    obs-studio

    brightnessctl
  ];

  fonts.packages = with pkgs; [
    commit-mono
    nerd-fonts.go-mono
  ];

  services.greetd = {
    enable = true;
    settings = rec {
      initial_session = {
        command = "niri-session --config ~/.config/niri/config.kdl";
        user = "oscar";
      };
      default_session = initial_session;
    };
  };
  
  system.stateVersion = "26.05";
}
