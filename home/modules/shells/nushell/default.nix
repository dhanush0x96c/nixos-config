{ ... }:

{
  imports = [
    ./settings.nix
    ./aliases.nix
  ];

  programs.nushell.enable = true;
}
