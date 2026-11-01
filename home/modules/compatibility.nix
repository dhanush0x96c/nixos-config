_:

{
  # Adopt the new default to silence the migration warning:
  # "The default value of `programs.nushell.loadSessionVariables` has changed from `false` to `true`."
  programs.nushell.loadSessionVariables = true;

  # Stylix's Rofi target sets `programs.rofi.font`, which has been renamed to
  # `programs.rofi.settings.font` in the current Home Manager. Disable the
  # Stylix Rofi target until upstream Stylix is updated to use the new option.
  stylix.targets.rofi.enable = false;

  # Stylix's OpenCode target sets `programs.opencode.tui`, which is ignored by
  # OpenCode 2. Disable the target to suppress the deprecation warning.
  stylix.targets.opencode.enable = false;
}
