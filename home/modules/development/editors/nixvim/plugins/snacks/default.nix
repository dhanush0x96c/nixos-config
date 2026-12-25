{ ... }:

{
  plugins.snacks.enable = true;

  imports = [
    ./bigfile.nix
    ./bufdelete.nix
    ./dashboard.nix
    ./explorer.nix
    ./git.nix
    ./image.nix
    ./indent.nix
    ./input.nix
    ./notifier.nix
    ./picker.nix
    ./scratch.nix
    ./scroll.nix
    ./statuscolumn.nix
    ./toggle.nix
  ];
}
