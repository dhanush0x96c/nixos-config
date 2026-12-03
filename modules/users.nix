{ pkgs, ... }:

{
  users.users."dhanush" = {
    isNormalUser = true;
    description = "Dhanush Shetty";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.nushell;
  };

  programs.nushell.enable = true;
  environment.shells = with pkgs; [ nushell ];
}
