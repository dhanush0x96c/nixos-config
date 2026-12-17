{ config, ... }:

let
  c = config.lib.stylix.colors.withHashtag;
in
{
  stylix.targets.zellij.enable = false;

  programs.zellij.settings = {
    theme = "tokyo-night-moon";

    themes.tokyo-night-moon = {
      text_unselected = {
        base = c.base05;
        background = c.base00;
        emphasis_0 = c.base09;
        emphasis_1 = c.base0C;
        emphasis_2 = c.base0B;
        emphasis_3 = c.base0E;
      };
      text_selected = {
        base = c.base05;
        background = c.base02;
        emphasis_0 = c.base09;
        emphasis_1 = c.base0C;
        emphasis_2 = c.base0B;
        emphasis_3 = c.base0E;
      };
      ribbon_unselected = {
        base = c.base04;
        background = c.base01;
        emphasis_0 = c.base08;
        emphasis_1 = c.base05;
        emphasis_2 = c.base0D;
        emphasis_3 = c.base0E;
      };
      ribbon_selected = {
        base = c.base00;
        background = c.base0D;
        emphasis_0 = c.base08;
        emphasis_1 = c.base0A;
        emphasis_2 = c.base00;
        emphasis_3 = c.base0E;
      };
      table_title = {
        base = c.base0B;
        background = c.base00;
        emphasis_0 = c.base09;
        emphasis_1 = c.base0C;
        emphasis_2 = c.base0B;
        emphasis_3 = c.base0E;
      };
      table_cell_unselected = {
        base = c.base05;
        background = c.base00;
        emphasis_0 = c.base09;
        emphasis_1 = c.base0C;
        emphasis_2 = c.base0B;
        emphasis_3 = c.base0E;
      };
      table_cell_selected = {
        base = c.base05;
        background = c.base02;
        emphasis_0 = c.base09;
        emphasis_1 = c.base0C;
        emphasis_2 = c.base0B;
        emphasis_3 = c.base0E;
      };
      list_unselected = {
        base = c.base05;
        background = c.base00;
        emphasis_0 = c.base09;
        emphasis_1 = c.base0C;
        emphasis_2 = c.base0B;
        emphasis_3 = c.base0E;
      };
      list_selected = {
        base = c.base05;
        background = c.base02;
        emphasis_0 = c.base09;
        emphasis_1 = c.base0C;
        emphasis_2 = c.base0B;
        emphasis_3 = c.base0E;
      };
      frame_unselected = {
        base = c.base03;
        background = c.base00;
        emphasis_0 = c.base09;
        emphasis_1 = c.base0C;
        emphasis_2 = c.base0B;
        emphasis_3 = c.base0E;
      };
      frame_selected = {
        base = c.base0D;
        background = c.base00;
        emphasis_0 = c.base09;
        emphasis_1 = c.base0C;
        emphasis_2 = c.base0B;
        emphasis_3 = c.base0E;
      };
      frame_highlight = {
        base = c.base09;
        background = c.base00;
        emphasis_0 = c.base0E;
        emphasis_1 = c.base0A;
        emphasis_2 = c.base0A;
        emphasis_3 = c.base0A;
      };
      exit_code_success = {
        base = c.base0B;
        background = c.base00;
        emphasis_0 = c.base0C;
        emphasis_1 = c.base00;
        emphasis_2 = c.base0E;
        emphasis_3 = c.base0D;
      };
      exit_code_error = {
        base = c.base08;
        background = c.base00;
        emphasis_0 = c.base0A;
        emphasis_1 = c.base00;
        emphasis_2 = c.base00;
        emphasis_3 = c.base00;
      };
      multiplayer_user_colors = {
        player_1 = c.base0E;
        player_2 = c.base0D;
        player_3 = c.base0C;
        player_4 = c.base0B;
        player_5 = c.base0A;
        player_6 = c.base09;
        player_7 = c.base08;
        player_8 = c.base05;
        player_9 = c.base04;
        player_10 = c.base03;
      };
    };
  };
}
