{ pkgs, ... }:

{
  programs.zsh = {
    shellAliases = (import ../common-aliases.nix pkgs) // {
      md = "mkdir -p";
    };

    shellGlobalAliases = {
      G = "| ${pkgs.ripgrep}/bin/rg";
      Y = "| ${pkgs.wl-clipboard}/bin/wl-copy";
      P = "${pkgs.wl-clipboard}/bin/wl-paste >";
      N = "> /dev/null 2>&1";
      NE = "2> /dev/null";
      NO = "> /dev/null";
    };
  };
}
