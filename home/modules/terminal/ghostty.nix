_:

{
  stylix.targets.ghostty = {
    opacity.enable = false;
    fonts.enable = false;
  };

  programs.ghostty = {
    enable = true;

    settings = {
      # FIXME: Slow cold startup (~1.6-1.8s vs Kitty's ~0.7s) because GTK4 walks
      # uncached icon dirs in XDG_DATA_DIRS (hicolor, breeze, breeze-dark via
      # Papirus-Dark inheritance) twice (~52k syscalls). Setting
      # gtk-single-instance = true avoids paying this on subsequent windows;
      # generating icon-theme.cache for those themes fixes the cold-start scan.
      font-family = "JetBrainsMono Nerd Font Mono";
      font-size = 16;
      # Tuned higher than Kitty's 0.8 because Ghostty's background-opacity renders more transparently
      background-opacity = 0.9;
      shell-integration-features = "no-cursor";
      command = "zellij";
    };
  };
}
