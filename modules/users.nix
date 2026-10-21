{ pkgs, ... }:

{
  users.users.leandro = {
    isNormalUser = true;
    description = "Leandro Barbosa";
    shell = pkgs.zsh;

    extraGroups = [
      "networkmanager"
      "wheel"
    ];

    packages = with pkgs; [
      kdePackages.kate
    ];

    
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      shx = "sudo -E hx";
      env-c   = "cd ~/Documentos/estudos-c && nix-shell";
      env-py  = "cd ~/Documentos/estudos-python && nix-shell";
      env-lua = "cd ~/Documentos/estudos-lua && nix-shell";
      env-go = "cd ~/Documentos/estudos-go && nix-shell";

      # Gammastep filters (Calibrados por identidade visual)
      nord            = "gammastep -m wayland -O 6500 -g 0.78:0.88:1 -b 0.40 &!";
      dracula         = "gammastep -m wayland -O 6500 -g 0.88:0.8:1 -b 0.40 &!";
      blue            = "gammastep -m wayland -O 6500 -g 0.7:0.7:1.1 -b 0.40 &!";
      everforest      = "gammastep -m wayland -O 6500 -g 0.92:1:0.84 -b 0.40 &!";
      red             = "gammastep -m wayland -O 6500 -g 1.1:0.7:0.7 -b 0.40 &!";
      pink            = "gammastep -m wayland -O 6500 -g 0.8:0.5:0.8 -b 0.40 &!";
      

      # Gruvbox: Retro, rústico e confortavelmente amarelado/laranja (Ajustado para ficar mais aconchegante)
      gruvbox         = "gammastep -m wayland -O 4000 -g 1:0.85:0.60 -b 0.40 &!";

      # Kanagawa Dragon: Variação fria e de baixo contraste (Mais escura, cinza-esverdeada)
      kanagawa-dragon = "gammastep -m wayland -O 6500 -g 0.85:0.95:0.90 -b 0.40 &!";

      # Catppuccin Mocha: Neutro, profundo e escuro (Cores equilibradas e dessaturadas, brilho menor)
      catppuccin-mocha = "gammastep -m wayland -O 6500 -g 1:0.88:0.95 -b 0.40 &!";

      # Rose Pine Moon: O "Soho Vibes" autêntico, puxando para o lavanda/íris (Mais azul/rosa controlado)
      rosepine-moon   = "gammastep -m wayland -O 6500 -g 1:0.76:0.91 -b 0.40 &!";

      # Cyberpunk: O clássico Neon Cortante (Azul ciano e rosa chocando)
      cyberpunk       = "gammastep -m wayland -O 6500 -g 0.70:0.95:1 -b 0.40 &!";

      # Oxocarbon: Inspirado no IBM Carbon, focado em cinzas industriais e azuis vibrantes
      oxocarbon       = "gammastep -m wayland -O 6500 -g 0.80:0.88:1 -b 0.40 &!";
      

    };

    interactiveShellInit = ''
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
      fastfetch
    '';

    histSize = 10000;
    histFile = "$HOME/.zsh_history";
    setOptions = [
      "HIST_IGNORE_ALL_DUPS"
    ];
  };

  programs.starship.enable = true;
}
