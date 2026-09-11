{ pkgs, inputs, ... }:

{
  # --- Módulos do Sistema ---
  programs.firefox.enable = true;
  programs.git.enable = true;      
  programs.thunar.enable = true;   
  programs.htop.enable = true;     

  # Ajuste crucial para o swaylock funcionar sem o Home Manager
  security.pam.services.swaylock = {}; 

  # --- Pacotes Independentes ---
  environment.systemPackages = with pkgs; [
    wget
    spotify
    zed-editor
    pcsx2
    btop
    fastfetch
    brave
    helix
    alacritty
    fuzzel
    swaylock # Voltou para cá
    mako
    swayidle
    playerctl
    yazi
    kitty
    starship
    tree
    imv
    gammastep

    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # --- Fontes do Sistema ---
  fonts.packages = with pkgs; [
    nerd-fonts.roboto-mono
    nerd-fonts._0xproto
    maple-mono.NF
  ];
}
