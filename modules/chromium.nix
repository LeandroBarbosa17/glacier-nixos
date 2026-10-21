{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (chromium.override { 
      enableWideVine = true; 
      commandLineArgs = [
        "--disable-features=HardwareMediaKeyHandling"
        "--enable-features=EnableTabMuting"
      ];
    })
  ];

  programs.chromium = {
    enable = true;

    extraOpts = {
      # Não oferecer para salvar senhas
      PasswordManagerEnabled = false;

      # Não permitir acesso à localização
      DefaultGeolocationSetting = 2;

      # Não permitir acesso à câmera
      DefaultMediaStreamSetting = 2;

      # Não permitir notificações
      DefaultNotificationsSetting = 2;

      # Não usar o Google Tradutor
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
        "https://nixos.org/"
      ];
    };

    initialPrefs = {
      # Mostrar barra de favoritos
      bookmark_bar.show_on_all_tabs = true;

      # Aceleração gráfica
      hardware_acceleration_mode.enabled = true;
            
      # Usar barra de título e bordas do sistema
      browser.custom_chrome_frame = false;
      
    };

    extensions = [
      "hfjbmagddngcpeloejdejnfgbamkjaeg" # Vimium-C
      "jfkamlikjbpcgjcdicpjaofammhfgjjh" # Auto Claim Twitch Channel Points
      "clngdbkpkpeebahjckkjfobafhncgmne" # Stylus
      "mgngbgbhliflggkamjnpdmegbkidiapm" # Remove Youtube Shorts
      "bgnkhhnnamicmpeenaelnjfhikgbkllg" # AdGuard
      "gkeojjjcdcopjkbelgbcpckplegclfeg" # AdGuard Extra
      "hafcajcllbjnoolpfngclfmmgpikdhlm" # Monochromate
    ];
  };
}
