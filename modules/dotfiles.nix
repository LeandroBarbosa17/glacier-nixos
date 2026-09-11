{ config, pkgs, ... }:

{
  system.activationScripts.linksDotfiles = {
    text = ''
      USER_HOME="/home/leandro"
      REPO_DIR="/etc/nixos/dotfiles" 

      mkdir -p "$USER_HOME/.config"

      create_link() {
        SRC="$1"
        DEST="$2"
        if [ -e "$SRC" ]; then
          rm -rf "$DEST"
          ln -s "$SRC" "$DEST"
          chown -h leandro:users "$DEST"
        fi
      }

      create_link "$REPO_DIR/fastfetch" "$USER_HOME/.config/fastfetch"
      create_link "$REPO_DIR/helix"     "$USER_HOME/.config/helix"
      create_link "$REPO_DIR/kitty"     "$USER_HOME/.config/kitty"
      create_link "$REPO_DIR/niri"      "$USER_HOME/.config/niri"
      create_link "$REPO_DIR/yazi"      "$USER_HOME/.config/yazi"
      create_link "$REPO_DIR/starship.toml" "$USER_HOME/.config/starship.toml"
    '';
  };
}

