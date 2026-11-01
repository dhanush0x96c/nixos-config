_:

{
  # Disable the Stylix GtkSourceView target/overlay.
  # Stylix's GtkSourceView target uses a nixpkgs overlay to inject XML syntax
  # themes into `gtksourceview5`. Because `papers` depends on `libspelling` which
  # depends on `gtksourceview5`, modifying `gtksourceview5` invalidates the upstream
  # derivation hashes for all downstream packages. This results in binary cache misses
  # on `cache.nixos.org` and forces a full source build of `papers` (Rust + C) on
  # every system rebuild/flake update.
  #
  # Disabling this target leaves `gtksourceview5` and `papers` matching upstream
  # Hydra derivations so they can be downloaded as pre-built binaries. The only effect
  # is that GNOME text editors (Gedit, GNOME Builder) will not receive an auto-generated
  # Stylix syntax theme, which are not used on this system.
  stylix.targets.gtksourceview.enable = false;
}
