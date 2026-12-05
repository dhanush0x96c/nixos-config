_:

{
  plugins.auto-save = {
    enable = true;
    settings = {
      noautocmd = true;
      trigger_events = {
        immediate_save = [ "FocusLost" ];
        defer_save.__empty = { };
        cancel_deferred_save.__empty = { };
      };
    };
  };
}
