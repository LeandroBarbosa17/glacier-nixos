{ pkgs, ... }:

{
  boot.loader = {
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true;

      theme = pkgs.stdenv.mkDerivation {
        pname = "illyasviel-grub-theme";
        version = "1.0";

        src = pkgs.fetchFromGitHub {
          owner = "13atm01";
          repo = "GRUB-Theme";
          rev = "master";
          hash = "sha256-Zy6nsO1mt8l1N68zHmSiUtwhOGccSX0JDCkyng807JY=";
        };

        installPhase = ''
          mkdir -p $out
          find . -type d -name "Illya-Maid-Version" -exec cp -r {}/. $out/ \;
        '';
      };
    };

    efi.canTouchEfiVariables = true;
  };
}
