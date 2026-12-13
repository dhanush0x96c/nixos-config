{ config, lib, ... }:

let
  starshipBin = lib.getExe config.programs.starship.package;
in
{
  programs = {
    starship.settings.profiles = {
      transient = "$character";
      transient-right = "$cmd_duration";
    };

    nushell.extraConfig = lib.mkIf config.programs.starship.enableNushellIntegration ''
      $env.TRANSIENT_PROMPT_COMMAND = {|| ^${starshipBin} prompt --profile=transient $"--status=($env.LAST_EXIT_CODE)" --terminal-width (term size).columns }
      $env.TRANSIENT_PROMPT_INDICATOR = ""
      $env.TRANSIENT_PROMPT_COMMAND_RIGHT = {||
        let cmd_duration = if $env.CMD_DURATION_MS == "0823" { 0 } else { $env.CMD_DURATION_MS }
        ^${starshipBin} prompt --profile=transient-right --cmd-duration $cmd_duration --terminal-width (term size).columns
      }
    '';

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
        RPROMPT="$(${starshipBin} prompt --profile=transient-right --terminal-width="$COLUMNS" --cmd-duration="''${STARSHIP_DURATION:-}")"
        RPROMPT="''${RPROMPT% }"
        zle .reset-prompt
      }
      zle -N zle-line-finish __starship_zle_line_finish
    '';
  };

  # TODO: Add transient prompt for Bash
}
