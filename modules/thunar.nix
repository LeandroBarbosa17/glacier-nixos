{ config, pkgs, ... }:

{
  # Habilita o Thunar e seus plugins
  programs.thunar.enable = true;
  programs.thunar.plugins = with pkgs.xfce; [
    thunar-archive-plugin # Extrair e compactar arquivos pelo menu de contexto
    thunar-volman # Gerenciamento automático de mídias removíveis (pendrives)
  ];

  # Necessário para salvar as configurações e preferências do Thunar
  programs.xfconf.enable = true;

  # Serviços essenciais para montagem de discos, lixeira e miniaturas
  services.gvfs.enable = true; # Suporte a lixeira, rede e montagem de volumes
  services.tumbler.enable = true; # Geração de miniaturas (thumbnails) de imagens

}
