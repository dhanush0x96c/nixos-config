{ lib, ... }:

{
  imports = [
    ./character.nix
    ./cmd_duration.nix
    ./directory.nix
    ./git.nix
    ./jujutsu.nix
    ./os.nix
    ./shell.nix
    ./status.nix
    ./transient.nix
    ./vcs.nix
  ];

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
    enableNushellIntegration = true;

    settings = {
      add_newline = false;

      format = lib.concatStrings [
        "$os"
        "$shell"
        "$directory"
        "$vcs"
        "$fill"
        "$cmd_duration"
        "$status"
        "$line_break"
        "$character"
      ];

      fill.symbol = " ";
    };
  };
}
