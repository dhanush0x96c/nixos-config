_:

{
  # Adopt the new default to silence the migration warning:
  # "The default value of `programs.nushell.loadSessionVariables` has changed from `false` to `true`."
  programs.nushell.loadSessionVariables = true;

  # Stylix's OpenCode target sets `programs.opencode.tui`, which is ignored by
  # OpenCode 2. Disable the target to suppress the deprecation warning.
  stylix.targets.opencode.enable = false;

  # Stylix's wayprompt module targets `programs.wayprompt`, which was removed
  # from Home Manager as wayprompt was unmaintained and dropped from nixpkgs.
  stylix.targets.wayprompt.enable = false;
}
