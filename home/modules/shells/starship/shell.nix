{ config, ... }:

let
  c = config.lib.stylix.colors;
in
{
  programs.starship.settings.shell = {
    disabled = false;
    style = "#${c.base05}";
    bash_indicator = "";
    zsh_indicator = "󰆍";
    fish_indicator = "";
    nu_indicator = "󰧚";
  };
}
