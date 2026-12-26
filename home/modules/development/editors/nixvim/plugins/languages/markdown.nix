{ pkgs, ... }:

{
  filetype.extension.mdx = "markdown.mdx";

  extraPackages = with pkgs; [
    rumdl
  ];

  plugins = {
    lsp.servers = {
      marksman.enable = true;
      rumdl = {
        enable = true;
        settings.rumdl.disable = [ "MD013" ];
      };
    };

    render-markdown.enable = true;

    conform-nvim.settings.formatters_by_ft = {
      markdown = [ "rumdl" ];
      "markdown.mdx" = [ "rumdl" ];
    };
  };

  autoCmd = [
    {
      event = "FileType";
      pattern = [
        "markdown"
        "markdown.mdx"
      ];
      callback.__raw = ''
        function()
          vim.opt_local.wrap = true
          vim.opt_local.linebreak = true
        end
      '';
    }
  ];

  keymaps = [
    {
      mode = "n";
      key = "<leader>um";
      action = "<cmd>RenderMarkdown toggle<cr>";
      options.desc = "Toggle Render Markdown";
    }
  ];
}
