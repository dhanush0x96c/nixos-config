_: {
  # Adopt the new default and silence the Home Manager migration warning.
  programs.nushell.loadSessionVariables = true;

  # OpenCode 2 ignores the old TUI target; River is not used on this host.
  stylix.targets.opencode.enable = false;
  stylix.targets.river.enable = false;
}
