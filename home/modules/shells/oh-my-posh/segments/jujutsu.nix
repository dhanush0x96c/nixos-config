{ c }:

{
  type = "jujutsu";
  style = "plain";
  template = builtins.concatStringsSep "" [
    " "
    "<#${c.base0E}>{{ .ChangeID }}</>"
    "{{ if .ClosestBookmarks }}"
    "<#${c.base04}>:</>"
    "<#${c.base0B}>{{ .ClosestBookmarks }}{{ if .AheadCount }}⇡{{ .AheadCount }}{{ end }}</>"
    "{{ end }}"
    "{{ if .Working.Changed }}"
    " <#${c.base04}>[</><#${c.base0A}>{{ .Working.String }}</><#${c.base04}>]</>"
    "{{ end }}"
    "{{ if .Desc }}"
    " <#${c.base04}>\"</><#${c.base05}>{{ truncE 35 .Desc }}</><#${c.base04}>\"</>"
    "{{ end }}"
  ];
  options = {
    fetch_status = true;
    ignore_working_copy = false;
    fetch_ahead_counter = true;
  };
}
