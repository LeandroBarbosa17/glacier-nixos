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
      ll = "ls -l";
      shx = "sudo -E hx";
      update = "sudo nixos-rebuild switch";
    };

    interactiveShellInit = ''
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
    '';

    histSize = 10000;
    histFile = "$HOME/.zsh_history";
    setOptions = [
      "HIST_IGNORE_ALL_DUPS"
    ];
  };

  programs.starship.enable = true;
}
