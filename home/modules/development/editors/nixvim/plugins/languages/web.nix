{ pkgs, ... }:

{
  extraPackages = with pkgs; [
    oxfmt
  ];

  plugins = {
    lsp.servers = {
      cssls.enable = true;
      emmet_language_server.enable = true;
      html.enable = true;
      jsonls.enable = true;
      oxlint.enable = true;
      tailwindcss.enable = true;
      tsc.enable = true;
    };

    conform-nvim.settings.formatters_by_ft = {
      css = [ "oxfmt" ];
      html = [ "oxfmt" ];
      javascript = [ "oxfmt" ];
      javascriptreact = [ "oxfmt" ];
      json = [ "oxfmt" ];
      jsonc = [ "oxfmt" ];
      typescript = [ "oxfmt" ];
      typescriptreact = [ "oxfmt" ];
    };
  };
}
