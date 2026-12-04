{ c }:

let
  sep = "<#${c.base03}> • </>";
in
{
  type = "jujutsu";
  style = "plain";
  template = builtins.concatStringsSep "" [
    " "
    "{{ if .ClosestBookmarks }}"
    "<#${c.base0B}> {{ .ClosestBookmarks }}{{ if .AheadCount }}⇡{{ .AheadCount }}{{ end }}</>"
    sep
    "{{ end }}"
    "<#${c.base0E}>{{ .ChangeID }}</>"
    "{{ if .Working.Changed }}"
    sep
    "<#${c.base0A}>{{ .Working.String }}</>"
    "{{ end }}"
    "{{ if .Desc }}"
    sep
    "<#${c.base0D}>󰈚 </><#${c.base05}>{{ truncE 35 .Desc }}</>"
    "{{ end }}"
  ];
  options = {
    fetch_status = true;
    ignore_working_copy = false;
    fetch_ahead_counter = true;
  };
}
