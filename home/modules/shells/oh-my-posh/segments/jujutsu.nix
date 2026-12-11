{ c }:

{
  type = "jujutsu";
  style = "plain";
  template = builtins.concatStringsSep "" [
    " "
    "{{ if .ClosestBookmarks }}"
    "<#${c.base0B}>{{ .ClosestBookmarks }}{{ if .AheadCount }}⇡{{ .AheadCount }}{{ end }}</>"
    "{{ end }}"
    "<#${c.base0E}> {{ .ChangeID }}</>"
    "{{ if .Desc }}"
    " <#${c.base04}>‹<i>{{ truncE 35 .Desc }}</i>›</>"
    "{{ end }}"
    "{{ if .Working.Changed }}"
    " <#${c.base04}>[</><#${c.base0A}>{{ .Working.String }}</><#${c.base04}>]</>"
    "{{ end }}"
  ];
  options = {
    fetch_status = true;
    ignore_working_copy = false;
    fetch_ahead_counter = true;
  };
}
