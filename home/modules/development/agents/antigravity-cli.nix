{ config, ... }:

{
  programs.antigravity-cli = {
    enable = true;
    skills = import ./skills;

    settings = {
      colorScheme = "tokyo night";
      model = "Gemini 4 Hydrogen (Medium)";
      notifications = true;
      verbosity = "high";
    };

    permissions = {
      allow = [
        # Nix store & profile binaries (required for tools in PATH inside the terminal sandbox)
        "read_file(/nix/store)"
        "read_file(/run/current-system/sw/bin)"
        "read_file(/etc/profiles/per-user/${config.home.username}/bin)"

        # Cached documentation
        "read_file(${config.home.homeDirectory}/.cache/docs)"

        # Jujutsu configuration
        "read_file(${config.xdg.configHome}/jj)"

        # Common read and search commands
        "command(cat)"
        "command(fd)"
        "command(find)"
        "command(grep)"
        "command(ls)"
        "command(rg)"

        # Formatting commands
        "command(nix run nixpkgs#go -- fmt)"
        "command(nix run nixpkgs#gofmt)"
        "command(nix run nixpkgs#nixfmt)"
        "command(nix run nixpkgs#nixfmt-rfc-style)"
        "command(nix run nixpkgs#prettier)"
        "command(nix run nixpkgs#ruff)"

        # Git read commands
        "command(git branch)"
        "command(git diff)"
        "command(git log)"
        "command(git show)"
        "command(git status)"

        # JJ (Jujutsu) read commands
        "command(jj bookmark list)"
        "command(jj diff)"
        "command(jj log)"
        "command(jj root)"
        "command(jj show)"
        "command(jj status)"

        # Just commands
        "command(just)"
      ];
    };
  };

  home.file = {
    ".gemini/antigravity-cli/settings.json".force = true;
    ".gemini/config/rules/general.md".text = ''
      ---
      trigger: always_on
      ---
      ${builtins.readFile ./AGENTS.md}
    '';
  };
}
