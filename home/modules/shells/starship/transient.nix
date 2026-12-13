{ config, lib, ... }:

let
  starshipBin = lib.getExe config.programs.starship.package;
in
{
  programs = {
    nushell.extraConfig = lib.mkIf config.programs.starship.enableNushellIntegration ''
      $env.TRANSIENT_PROMPT_COMMAND = {|| ^${starshipBin} module $"--status=($env.LAST_EXIT_CODE)" character }
      $env.TRANSIENT_PROMPT_INDICATOR = ""
      $env.TRANSIENT_PROMPT_COMMAND_RIGHT = ""
    '';

    starship.settings.profiles.transient = "$character";

    zsh.initContent = lib.mkAfter ''
      __starship_prompt="$PROMPT"
      __starship_rprompt="$RPROMPT"

      __starship_transient_precmd() {
        PROMPT="$__starship_prompt"
        RPROMPT="$__starship_rprompt"
      }
      add-zsh-hook precmd __starship_transient_precmd

      __starship_zle_line_finish() {
        PROMPT="$(${starshipBin} prompt --profile=transient --terminal-width="$COLUMNS" --keymap="''${KEYMAP:-}" --status="''${STARSHIP_CMD_STATUS:-}" --pipestatus="''${STARSHIP_PIPE_STATUS[*]:-}")"
        RPROMPT=""
        zle .reset-prompt
      }
      zle -N zle-line-finish __starship_zle_line_finish
    '';
  };

  # TODO: Add transient prompt for Bash
}
