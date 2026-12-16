_:

{
  stylix.targets.ghostty = {
    opacity.enable = false;
    fonts.enable = false;
  };

  programs.ghostty = {
    enable = true;

    settings = {
      font-family = "JetBrainsMono Nerd Font Mono";
      font-size = 16;
      # Tuned higher than Kitty's 0.8 because Ghostty's background-opacity renders more transparently
      background-opacity = 0.9;
      shell-integration-features = "no-cursor";
      command = "zellij";
    };
  };
}
