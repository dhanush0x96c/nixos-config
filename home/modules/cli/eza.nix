_:

{
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    git = true;
    icons = "auto";
    extraOptions = [
      "--hyperlink"
      "--header"
      "--group"
      "--group-directories-first"
    ];
  };
}
