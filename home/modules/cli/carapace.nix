{ pkgs, ... }:

{
  programs.carapace = {
    enable = true;
    enableNushellIntegration = true;
    enableZshIntegration = true;
  };

  xdg.configFile."carapace/bridge/zsh/.zshrc".text = ''
    fpath=(${pkgs.nix}/share/zsh/site-functions $fpath)
  '';

  xdg.configFile."carapace/specs/nix.yaml".text = ''
    # yaml-language-server: $schema=https://carapace.sh/schemas/command.json
    name: nix
    description: a powerful package manager for Linux and other Unix systems
    parsing: disabled
    completion:
      positionalany: ["$carapace.bridge.Zsh([nix])"]
  '';
}
