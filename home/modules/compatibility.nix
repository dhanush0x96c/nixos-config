_: {
  # Adopt the new default and silence the Home Manager migration warning.
  programs.nushell.loadSessionVariables = true;

  # Keep Stylix's version check disabled while its pin differs from Home Manager.
  stylix.enableReleaseChecks = false;

  # OpenCode 2 ignores the old TUI target; River is not used on this host.
  stylix.targets.opencode.enable = false;
  stylix.targets.river.enable = false;
}
