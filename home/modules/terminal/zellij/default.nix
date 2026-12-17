_:

{
  imports = [
    ./scripts.nix
    ./settings.nix
    ./theme.nix
    ./keybindings.nix
    ./layouts.nix
  ];

  programs.zellij.enable = true;
}
