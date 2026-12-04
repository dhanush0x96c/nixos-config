{ lib, ... }:

{
  imports = [
    ./directory.nix
    ./git.nix
    ./jujutsu.nix
    ./os.nix
    ./shell.nix
    ./vcs.nix
  ];

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
    enableNushellIntegration = true;

    settings = {
      format = lib.concatStrings [
        "$os"
        "$shell"
        "$directory"
        "$vcs"
        "$line_break"
        "$character"
      ];
    };
  };
}
