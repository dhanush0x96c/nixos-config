{ config, ... }:

let
  c = config.lib.stylix.colors;
  sep = "[ • ](#${c.base03})";
in
{
  programs.starship.settings = {
    git_branch = {
      symbol = " ";
      style = "#${c.base0B}";
      only_attached = true;
      format = "[$symbol$branch]($style)";
    };

    git_commit = {
      only_detached = true;
      commit_hash_length = 7;
      style = "#${c.base0E}";
      format = "[$hash]($style)";
    };

    git_state = {
      rebase = " REBASE";
      merge = " MERGE";
      cherry_pick = " CHERRY-PICK";
      revert = "↺ REVERT";
      style = "#${c.base0E}";
      format = "(${sep}[$state( $progress_current/$progress_total)]($style))";
    };

    git_status = {
      ahead = " [⇡\${count}](#${c.base0B})";
      behind = " [⇣\${count}](#${c.base08})";
      diverged = " [⇡\${ahead_count}](#${c.base0B}) [⇣\${behind_count}](#${c.base08})";
      stashed = "${sep}[󰏖 \${count}](#${c.base0E})";
      conflicted = "${sep}[✖ \${count} conflict(s)](#${c.base08})";
      staged = "${sep}[ +\${count}](#${c.base0B})";
      modified = "${sep}[✎ ~\${count}](#${c.base0A})";
      untracked = "${sep}[? \${count}](#${c.base0A})";
      deleted = "${sep}[✘ -\${count}](#${c.base08})";
      renamed = "${sep}[» \${count}](#${c.base0A})";
      format = "$ahead_behind$stashed$conflicted$staged$modified$renamed$deleted$untracked";
    };
  };
}
