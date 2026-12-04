_:

{
  # Override Ctrl+L to run `clear --keep-scrollback` via executehostcommand so
  # Nushell re-evaluates PROMPT_COMMAND (reloading Starship) instead of Reedline's
  # default ClearScreen, which only repaints the cached prompt.
  programs.nushell.extraConfig = ''
    $env.config.keybindings ++= [
      {
        name: clear_screen_and_reload_prompt
        modifier: control
        keycode: char_l
        mode: [emacs, vi_insert, vi_normal, helix_insert, helix_normal]
        event: { send: executehostcommand, cmd: "clear --keep-scrollback" }
      }
    ]
  '';
}
