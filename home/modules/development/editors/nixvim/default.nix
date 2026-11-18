{ inputs, ... }:

{
  imports = [
    inputs.nixvim.homeModules.nixvim
  ];

  stylix.targets.nixvim.enable = false;

  programs.nixvim = {
    enable = true;

    defaultEditor = true;

    imports = [
      ./config
      ./plugins
    ];
  };
}
