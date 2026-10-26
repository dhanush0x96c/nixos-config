_:

{
  plugins.refactoring = {
    enable = true;

    settings = {
      prompt_func_return_type = {
        go = true;
      };
      prompt_func_param_type = {
        go = true;
      };

      show_success_message = true;
    };
  };

  keymaps = [
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>rr";
      action.__raw = "function() require('refactoring').select_refactor({ prefer_ex_cmd = true }) end";
      options.desc = "Refactor";
    }
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>rm";
      action.__raw = "function() vim.api.nvim_input(':Refactor extract_func ') end";
      options.desc = "Extract Function (Method)";
    }
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>rv";
      action.__raw = "function() vim.api.nvim_input(':Refactor extract_var ') end";
      options.desc = "Extract Variable";
    }
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>ri";
      action.__raw = "function() vim.api.nvim_input(':Refactor inline_var ') end";
      options.desc = "Inline Variable";
    }
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>rI";
      action.__raw = "function() vim.api.nvim_input(':Refactor inline_func ') end";
      options.desc = "Inline Function";
    }
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>rb";
      action.__raw = "function() vim.api.nvim_input(':Refactor extract_func_to_file ') end";
      options.desc = "Extract Function to File";
    }
  ];
}
