{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.carapace = {
    enable = true;
    enableNushellIntegration = true;
    enableZshIntegration = true;
  };

  # Wrap jujutsu to strip its bundled shell completions so they do not take
  # precedence over carapace (e.g., Nushell's vendor/autoload `extern`s).
  programs.jujutsu.package = lib.mkIf config.programs.jujutsu.enable (
    pkgs.symlinkJoin {
      name = "jujutsu-${pkgs.jujutsu.version}-no-completions";
      paths = [ pkgs.jujutsu ];
      postBuild = ''
        rm -rf \
          $out/share/bash-completion \
          $out/share/fish \
          $out/share/nushell \
          $out/share/zsh
      '';
    }
  );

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
