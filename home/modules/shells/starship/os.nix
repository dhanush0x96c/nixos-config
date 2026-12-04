{ config, ... }:

let
  c = config.lib.stylix.colors;
in
{
  programs.starship.settings.os = {
    disabled = false;
    style = "#${c.base05}";
    symbols = {
      NixOS = " ";
    };
  };
}
