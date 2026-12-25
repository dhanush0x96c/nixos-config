{ pkgs, ... }:

{
  programs.nushell = {
    shellAliases = (import ../common-aliases.nix pkgs) // {
      md = "mkdir";
    };
  };
}
