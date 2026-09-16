{ pkgs, ... }:

{
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;

      theme = pkgs.stdenv.mkDerivation {
        pname = "illyasviel-grub-theme";
        version = "1.0";

        src = pkgs.fetchFromGitHub {
          owner = "13atm01";
          repo = "GRUB-Theme";
          rev = "master";
          hash = "sha256-sspPm9QLInbKWTkkPP7p6KATugzcjm3MSuTBpEpRaQM=";
        };

        installPhase = ''
          mkdir -p $out
          cp -r "Illyasviel von Einzbern (Maid Version)/Illya-Maid-Version/"* $out/
        '';
      };
    };

    efi.canTouchEfiVariables = true;
  };
}
