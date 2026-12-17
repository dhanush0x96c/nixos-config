_:

{
  programs.zellij.layouts = {
    compact-top = ''
      layout {
          default_tab_template {
              pane size=1 borderless=true {
                  plugin location="compact-bar"
              }
              children
          }
      }
    '';

    dev = ''
      layout {
          default_tab_template {
              pane size=1 borderless=true {
                  plugin location="compact-bar"
              }
              children
          }
          tab name="Agent" {
              pane command="bash" {
                  args "-c" "exec ''${AGENT_CMD:-codex}"
              }
          }
          tab name="Editor" {
              pane command="nvim"
          }
          tab name="Shell"
      }
    '';
  };
}
