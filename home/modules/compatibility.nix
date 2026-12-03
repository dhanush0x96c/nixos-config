_:

{
  # Adopt the new default to silence the migration warning:
  # "The default value of `programs.nushell.loadSessionVariables` has changed from `false` to `true`."
  programs.nushell.loadSessionVariables = true;

  # Home Manager bumped to 26.11 ahead of Stylix's release check.
  # Disable the version mismatch warning while both track unstable.
  stylix.enableReleaseChecks = false;

  # Stylix's OpenCode target sets `programs.opencode.tui`, which is ignored by
  # OpenCode 2. Disable the target to suppress the deprecation warning.
  stylix.targets.opencode.enable = false;
}
