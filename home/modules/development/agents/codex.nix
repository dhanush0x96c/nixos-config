{ pkgs, ... }:

{
  programs.codex = {
    enable = true;
    mutableSettings = true;
    context = ./AGENTS.md;
    settings = {
      check_for_update_on_startup = false;
      tui.notifications = true;
    };
    skills = import ./skills;
  };

  home.packages = [ pkgs.bubblewrap ];
}
