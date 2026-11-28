{ pkgs, inputs, ... }:

{
  # --- Módulos do Sistema ---
  programs.git.enable = true;
  programs.htop.enable = true;

  # Ajuste crucial para o swaylock funcionar sem o Home Manager
  security.pam.services.swaylock = { };

  # --- Pacotes Independentes ---
  environment.systemPackages = with pkgs; [
    wget
    spotify
    pcsx2
    btop
    fastfetch
    alacritty
    swaylock # Voltou para cá
    swayidle
    playerctl
    yazi
    kitty
    starship
    tree
    imv
    gammastep
    bibata-cursors
    mpvpaper
    mpv

    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # --- Fontes do Sistema ---
  fonts.packages = with pkgs; [
    nerd-fonts.roboto-mono
    nerd-fonts._0xproto
    maple-mono.NF
  ];
}
