{ config, ... }:

let
  c = config.lib.stylix.colors.withHashtag;
in
{
  programs.zellij.settings = {
    pane_frames = true;
    ui.pane_frames = {
      rounded_corners = true;
      hide_session_name = true;
      border_style = "single";
      floating_border_rounded_corners = true;
    };

    default_layout = "compact-top";
    scroll_buffer_size = 50000;
    mouse_mode = true;
    mouse_hover_effects = true;
    mouse_hover_tips = true;
    styled_underlines = true;
    copy_command = "wl-copy";
    show_startup_tips = false;
    show_release_notes = false;
    show_setup_screen = false;
    default_mode = "locked";
    explicit_theme_hue = "dark";

    terminal = {
      font = "JetBrainsMono Nerd Font Mono";
      font_size = 16;
      opacity = 0.8;

      # TODO: Remove once upstream Stylix supports theming Zellij's native terminal (`terminal.theme`).
      theme = {
        foreground = c.base05;
        background = c.base00;
        cursor = c.base05;
        black = c.base00;
        red = c.base08;
        green = c.base0B;
        yellow = c.base0A;
        blue = c.base0D;
        magenta = c.base0E;
        cyan = c.base0C;
        white = c.base05;
        bright_black = c.base03;
        bright_red = c.base08;
        bright_green = c.base0B;
        bright_yellow = c.base0A;
        bright_blue = c.base0D;
        bright_magenta = c.base0E;
        bright_cyan = c.base0C;
        bright_white = c.base07;
      };
    };
  };
}
