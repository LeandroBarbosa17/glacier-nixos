# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ./modules/boot.nix
    ./modules/networking.nix
    ./modules/locale.nix
    ./modules/audio.nix
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/nix.nix
    ./modules/niri.nix
    ./modules/noctalia.nix
    ./modules/spicetify.nix
    ./modules/dotfiles.nix
    ./modules/firefox.nix
    #./modules/chromium.nix
    ./modules/nixvim.nix
    #./modules/thunar.nix
    ./modules/brave.nix
    ./modules/luciole.nix
  ];

  system.stateVersion = "26.05"; # Did you read the comment?

}
