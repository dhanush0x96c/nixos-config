{ config, lib, ... }:

let
  starshipBin = lib.getExe config.programs.starship.package;
in
{
  programs.nushell.extraConfig = lib.mkIf config.programs.starship.enableNushellIntegration ''
    $env.TRANSIENT_PROMPT_COMMAND = {|| ^${starshipBin} module $"--status=($env.LAST_EXIT_CODE)" character }
    $env.TRANSIENT_PROMPT_INDICATOR = ""
    $env.TRANSIENT_PROMPT_COMMAND_RIGHT = ""
  '';

  # TODO: Add transient prompt for Zsh
  # TODO: Add transient prompt for Bash
}
