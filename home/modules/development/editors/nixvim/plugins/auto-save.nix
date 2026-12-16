_:

{
  plugins.auto-save = {
    enable = true;
    settings = {
      noautocmd = true;
      debounce_delay = 500;
      trigger_events = {
        immediate_save = [
          "BufLeave"
          "WinLeave"
          "TabLeave"
          "FocusLost"
        ];
        defer_save = [ "InsertLeave" ];
        cancel_deferred_save = [ "InsertEnter" ];
      };
    };
  };
}
