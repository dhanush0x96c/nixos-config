_:

{
  keymaps = [
    {
      mode = "n";
      key = "<leader>jr";
      action.__raw = ''
        function()
          local cwd = vim.fn.getcwd()
          local justfile = vim.fs.find(
            { "justfile", "Justfile", "JUSTFILE" },
            { path = cwd, upward = false, type = "file", limit = 1 }
          )
          if #justfile == 0 then
            vim.notify("No justfile found in " .. cwd, vim.log.levels.WARN)
            return
          end
          Snacks.terminal({ "just", "run" }, { cwd = cwd, auto_close = false, win = { keys = { q = "close" } } })
        end
      '';
      options.desc = "Run (just run)";
    }
    {
      mode = "n";
      key = "<leader>jt";
      action.__raw = ''
        function()
          local cwd = vim.fn.getcwd()
          local justfile = vim.fs.find(
            { "justfile", "Justfile", "JUSTFILE" },
            { path = cwd, upward = false, type = "file", limit = 1 }
          )
          if #justfile == 0 then
            vim.notify("No justfile found in " .. cwd, vim.log.levels.WARN)
            return
          end
          Snacks.terminal({ "just", "test" }, { cwd = cwd, auto_close = false, win = { keys = { q = "close" } } })
        end
      '';
      options.desc = "Test (just test)";
    }
  ];
}
