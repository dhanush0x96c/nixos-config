{ config, ... }:

let
  c = config.lib.stylix.colors;
in
{
  programs.starship.settings.directory = {
    style = "#${c.base0D}";
    format = "[$read_only]($read_only_style)[$path]($style) ";
    read_only = " ";
    read_only_style = "#${c.base0D}";
    truncation_length = 0;
    truncate_to_repo = true;
    substitutions = [
      {
        from = "^~$";
        to = "";
        regex = true;
      }
    ];
  };
}
