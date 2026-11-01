{ pkgs, ... }:

{
  programs.codex = {
    enable = true;
    skills = import ./skills;
  };

  home.packages = [ pkgs.bubblewrap ];
}
