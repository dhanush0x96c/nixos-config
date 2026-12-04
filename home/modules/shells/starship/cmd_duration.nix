{ config, ... }:

let
  c = config.lib.stylix.colors;
in
{
  programs.starship.settings.cmd_duration = {
    min_time = 500;
    style = "#${c.base0A}";
    format = "[ $duration]($style) ";
  };
}
