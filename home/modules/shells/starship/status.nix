{ config, ... }:

let
  c = config.lib.stylix.colors;
in
{
  programs.starship.settings.status = {
    disabled = false;
    style = "#${c.base08}";
    symbol = "✘ ";
    format = "[$symbol$status]($style)";
  };
}
