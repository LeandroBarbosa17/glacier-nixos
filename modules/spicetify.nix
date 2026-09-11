{ pkgs, inputs, ... }:

{
  imports = [
    inputs.spicetify-nix.nixosModules.default
  ];

  programs.spicetify =
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      enable = true;

      enabledExtensions = with spicePkgs.extensions; [
        adblock
        keyboardShortcut
      ];

      # 1. Escolhemos o tema embutido normalmente
      theme = spicePkgs.themes.burntSienna;
      colorScheme = "Base";
      
    };
}
