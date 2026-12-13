_:

{
  programs.nushell = {
    settings = {
      show_banner = false;
      history.file_format = "sqlite";

      completions = {
        algorithm = "fuzzy";
        sort = "smart";
        case_sensitive = false;
        quick = true;
        partial = true;
        use_ls_colors = true;
      };
    };
  };
}
