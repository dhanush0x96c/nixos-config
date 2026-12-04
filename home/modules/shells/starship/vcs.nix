{ config, ... }:

let
  c = config.lib.stylix.colors;
  # TODO: Detect upstream host icon (GitHub/GitLab/etc.) like OMP vcs_common
  remoteIcon = "[ ](#${c.base0B})";
in
{
  programs.starship.settings.vcs = {
    order = [
      "jj"
      "git"
    ];
    git_modules = "${remoteIcon}$git_branch$git_commit$git_state$git_status";
    jj_modules = "${remoteIcon}$jj_change$jj_bookmark$jj_status";
  };
}
