_:

{
  programs.zsh = {
    autocd = true;
    autosuggestion.enable = true;
    defaultKeymap = "emacs";
    enableCompletion = true;

    initContent = ''
      zle_highlight+=(paste:none)
    '';

    history = {
      append = true;
      expireDuplicatesFirst = true;
      extended = true;
      findNoDups = true;
      ignoreAllDups = true;
      ignoreSpace = true;
      saveNoDups = true;
      share = true;
      save = 5000;
      size = 5000;
    };

    localVariables = {
      WORDCHARS = "";
    };
  };
}
