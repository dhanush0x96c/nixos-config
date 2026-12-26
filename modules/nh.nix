_:

{
  programs.nh = {
    enable = true;
    flake = "/home/dhanush/nixos-config";
    clean = {
      enable = true;
      extraArgs = "--keep-since 4d --keep 3";
    };
  };
}
