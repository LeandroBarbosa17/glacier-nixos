{ pkgs, inputs, ... }:

{
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    wget
    git
    spotify
    zed-editor
    pcsx2
    htop
    btop
    fastfetch
    gopls
    go
    brave
    helix
    alacritty
    fuzzel
    swaylock
    mako
    swayidle
    playerctl
    yazi
    kitty
    starship
    tree

    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.roboto-mono
  ];
}
