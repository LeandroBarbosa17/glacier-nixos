{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    brave-origin
  ];

  # Gerencia as políticas (/etc/brave/policies/managed) e extensões do Brave Origin
  programs.chromium = {
    enable = true;

    extraOpts = {
      # Não oferecer para salvar senhas
      PasswordManagerEnabled = false;

      # Não permitir acesso à localização
      DefaultGeolocationSetting = 2;

      # Não permitir acesso à câmera e microfone
      DefaultMediaStreamSetting = 2;

      # Não permitir notificações
      DefaultNotificationsSetting = 2;

      # Não usar o tradutor embutido
      TranslateEnabled = false;

      # Economia de memória: habilitada + equilibrada
      HighEfficiencyModeEnabled = true;
      MemorySaverModeSavings = 1;

      # Não verificar erros de ortografia
      SpellcheckEnabled = false;

      # Não continuar executando aplicativos em segundo plano
      BackgroundModeEnabled = false;

      # Página específica na inicialização
      RestoreOnStartup = 4;
      RestoreOnStartupURLs = [
        "https://nixos.org"
      ];
    };

    extensions = [
      "hfjbmagddngcpeloejdejnfgbamkjaeg" # Vimium-C
      "jfkamlikjbpcgjcdicpjaofammhfgjjh" # Auto Claim Twitch Channel Points
      "clngdbkpkpeebahjckkjfobafhncgmne" # Stylus
      "hafcajcllbjnoolpfngclfmmgpikdhlm" # Monochromate
    ];
  };
}
