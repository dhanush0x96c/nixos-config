{ pkgs, ... }:

{
  imports = [
    ./cursor.nix
    ./fonts.nix
    ./icons.nix
    ./kde-icons.nix
  ];

  stylix = {
    enable = true;
    image = ../../assets/wallpapers/gargantua.jpg;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-moon.yaml";
    polarity = "dark";

    # Disable the system-wide nixpkgs overlay target. The overlay modifies
    # `gtksourceview5` derivation outputs, which invalidates upstream binary caches
    # for all downstream dependencies (e.g. `libspelling` and `papers`), forcing
    # a full local compilation from source. The Home Manager user target remains
    # active and generates `stylix.xml` into `XDG_DATA_HOME/gtksourceview-*/styles/`
    # without any package rebuilding.
    targets.gtksourceview.enable = false;
  };
}
