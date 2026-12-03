_:

{
  # nixpkgs (nixos-unstable) bumped to 26.11 ahead of Stylix's release check.
  # Disable the version mismatch warning while both track unstable.
  stylix.enableReleaseChecks = false;
}
