{ config, ... }:

let
  c = config.lib.stylix.colors;
in
{
  programs.starship.settings.character = {
    success_symbol = "[❯](#${c.base0B})";
    error_symbol = "[❯](#${c.base08})";
    vimcmd_symbol = "[❮](#${c.base0B})";
  };
}
