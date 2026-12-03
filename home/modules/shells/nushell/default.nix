{ ... }:

{
  imports = [
    ./settings.nix
    ./aliases.nix
  ];

  programs.nushell.enable = true;
  # TODO: Add shortcuts for `nix run "nixpkgs#"` and `nix shell "nixpkgs#"`
  # TODO: Add auto-pairing for quotes and brackets
}
