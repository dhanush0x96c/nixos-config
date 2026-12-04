{ config, ... }:

let
  c = config.lib.stylix.colors;
in
{
  programs.starship.settings = {
    # TODO: Show closest bookmark + ahead count (jj_bookmark only checks @ | @-)
    jj_bookmark = {
      style = "#${c.base0B}";
      # TODO: Revisit bookmark/remote format once better familiar with jj bookmarks and remotes
      format = "[:](#${c.base04})[$bookmark(@$remote)$diverged(+$overflow_count)]($style)";
    };

    jj_change = {
      prefix_style = "#${c.base0E}";
      change_offset_style = "#${c.base0E} bold";
      format = "[$change_prefix]($prefix_style)([/$change_offset]($change_offset_style))";
    };

    jj_status = {
      style = "#${c.base0A}";
      description_empty = "";
      immutable = "◆";
      conflicted = "!";
      added = "+$count";
      copied = "=$count";
      deleted = "-$count";
      modified = "~$count";
      renamed = ">$count";
      format = "( [\\[](#${c.base04})[$conflicted$immutable$added$deleted$modified$renamed$copied]($style)[\\]](#${c.base04}))";
    };

    # TODO: Show truncated @ description (skipped to avoid an extra jj invocation per prompt)
  };
}
