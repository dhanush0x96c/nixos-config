{ config, ... }:

let
  c = config.lib.stylix.colors;
  # TODO: Detect other upstream host icons (GitLab/etc.) like OMP vcs_common
in
{
  programs.starship.settings = {
    vcs = {
      order = [
        "jj"
        "git"
      ];
      git_modules = "\${custom.remote_icon}$git_branch$git_commit$git_state$git_status";
      jj_modules = "\${custom.remote_icon}$jj_bookmark$jj_change$jj_status";
    };

    custom.remote_icon = {
      when = true;
      command = "if [ -n \"$(git remote 2>/dev/null)\" ]; then printf ''; else printf ''; fi";
      style = "#${c.base0B}";
      format = "[$output ]($style)";
    };
  };
}
