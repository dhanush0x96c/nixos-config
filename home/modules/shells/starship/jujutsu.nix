{ config, ... }:

let
  c = config.lib.stylix.colors;
  sep = "[ • ](#${c.base03})";
in
{
  programs.starship.settings = {
    # TODO: Show closest bookmark + ahead count (jj_bookmark only checks @ | @-)
    jj_bookmark = {
      symbol = " ";
      style = "#${c.base0B}";
      format = "[$symbol$bookmark(@$remote)$diverged( \\(+$overflow_count others\\))]($style)${sep}";
    };

    jj_change = {
      prefix_style = "#${c.base0E}";
      change_offset_style = "#${c.base0E} bold";
      format = "[](#${c.base0E})[$change_prefix]($prefix_style)([/$change_offset]($change_offset_style))[\\(](#${c.base04})[$commit_prefix](#${c.base0D})[\\)](#${c.base04})";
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
      format = "(${sep}[($conflicted )($immutable )($added )($deleted )($modified )($renamed )($copied)]($style))";
    };

    # TODO: Show truncated @ description (skipped to avoid an extra jj invocation per prompt)
  };
}
