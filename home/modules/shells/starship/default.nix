{ lib, ... }:

{
  imports = [
    ./directory.nix
    ./os.nix
    ./shell.nix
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
        "$all"
      ];
    };
  };
}
