{ config, pkgs, ... }:

{
  programs.firefox = {
    enable = true;

    # Firefox normal do nixpkgs
    package = pkgs.firefox;

    # Idioma
    languagePacks = [
      "pt-BR"
      "en-US"
    ];

    # Preferências gerais do Firefox
    preferences = {
      # Usar o portal do KDE para o seletor de arquivos
      "widget.use-xdg-desktop-portal.file-picker" = 1;

      # Não perguntar se o Firefox deve ser o navegador padrão
      "browser.shell.checkDefaultBrowser" = false;

      # Não restaurar a sessão anterior automaticamente
      "browser.startup.page" = 1;

      # Página inicial / nova aba
      "browser.startup.homepage" = "https://nixos.org/";

      # Não preencher automaticamente senhas
      "signon.rememberSignons" = false;

      # Desativar sugestões de pesquisa na barra de endereço
      "browser.urlbar.suggest.searches" = false;

      # Desativar sugestões de histórico na barra de endereço
      "browser.urlbar.suggest.history" = true;

      # Desativar Pocket
      "extensions.pocket.enabled" = false;

      # Não mostrar estudos do Firefox
      "browser.newtabpage.activity-stream.feeds.telemetry" = false;
      "browser.newtabpage.activity-stream.telemetry" = false;

      # Impedir autoplay de mídia
      "media.autoplay.default" = 1;

      # Desativar Picture-in-Picture
      "media.videocontrols.picture-in-picture.video-toggle.enabled" = false;

      # Desativar "Usar configurações de desempenho recomendadas"
      "browser.preferences.defaultPerformanceSettings.enabled" = false;

      # Ativar aceleração de hardware
      "layers.acceleration.disabled" = false;

      # Ativar reprodução de conteúdo DRM
      "media.eme.enabled" = true;
      "browser.eme.ui.enabled" = true;

      # Desativar controles de mídia pelas teclas do teclado
      "media.hardwaremediakeys.enabled" = false;

      # --- DESEMPENHO (Fastfox) ---
      # Prioriza cache na RAM e melhora carregamento
      "browser.cache.disk.enable" = false;
      "browser.cache.memory.enable" = true;
      "browser.cache.memory.capacity" = 524288; # 512 MB na RAM
      "network.http.http3.enabled" = true;
      "gfx.webrender.all" = true;

      # --- PRIVACIDADE E SEGURANÇA (Securefox) ---
      # Modo HTTPS-Only e isolamento rigoroso de cookies
      "dom.security.https_only_mode" = true;
      "network.cookie.cookieBehavior" = 5; # Total Cookie Protection
      "privacy.trackingprotection.enabled" = true;
      "privacy.trackingprotection.socialtracking.enabled" = true;
      "media.peerconnection.ice.default_address_only" = true; # Evita vazamento de IP no WebRTC

      # --- LIMPEZA DE INTERFACE (Peskyfox) ---
      # Bloqueia pedidos irritantes de notificação e limpa a interface
      "permissions.default.desktop-notification" = 2; # Bloqueia pop-ups de notificação
      "browser.compactmode.show" = true; # Libera modo compacto na barra
      "extensions.htmlaboutaddons.recommendations.enabled" = false;
      "browser.messaging-system.whatsNewPanel.enabled" = false;
    };

    policies = {
      # Privacidade / telemetria
      DisableTelemetry = true;
      DisableFirefoxStudies = true;

      # Não permitir instalação manual de extensões desconhecidas.
      # As extensões declaradas abaixo continuam sendo instaladas.
      ExtensionSettings = {

        # uBlock Origin
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };

        # Vimium C
        "vimium-c@gdh1995.cn" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/vimium-c/latest.xpi";
          installation_mode = "force_installed";
        };

        # Stylus
        "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/styl-us/latest.xpi";
          installation_mode = "force_installed";
        };

        # Auto Claim Twitch Channel Points
        "{8e1ef2d7-d78f-47f9-9b69-c2806eb534fc}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/auto-claim-twitch-chnnl-points/latest.xpi";
          installation_mode = "force_installed";
        };

      };
    };
  };
}
