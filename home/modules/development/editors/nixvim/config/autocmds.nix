_:

{
  autoCmd = [
    {
      event = "BufWritePre";
      callback.__raw = ''
        function(event)
          if event.match:match("^%w%w+:[\\/][\\/]") then
            return
          end
          local file = (vim.uv or vim.loop).fs_realpath(event.match) or event.match
          vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
        end
      '';
      desc = "Create missing parent directories when saving a file";
    }
  ];
}
