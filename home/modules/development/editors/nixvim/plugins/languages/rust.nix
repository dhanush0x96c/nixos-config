{ pkgs, ... }:

{
  extraPackages = with pkgs; [
    cargo
    clippy
    rust-analyzer
    rustc
    rustfmt
  ];

  plugins = {
    rustaceanvim = {
      enable = true;
      settings = {
        server = {
          standalone = true;
          status_notify_level = false;
          default_settings = {
            rust-analyzer = {
              checkOnSave = false;
            };
          };
        };
      };
    };

    conform-nvim.settings.formatters_by_ft.rust = [
      "rustfmt"
    ];
  };

  autoCmd = [
    {
      event = "FileType";
      pattern = "rust";
      callback.__raw = ''
        function(args)
          require("mini.pairs").map_buf(args.buf, "i", "|", {
            action = "closeopen",
            pair = "||",
            neigh_pattern = "^[^%s|]",
            register = { cr = false },
          })
          require("mini.pairs").map_buf(args.buf, "i", "'", {
            action = "closeopen",
            pair = "\x27\x27",
            neigh_pattern = "^%s",
            register = { cr = false },
          })
          require("mini.pairs").map_buf(args.buf, "i", "<", {
            action = "open",
            pair = "<>",
            neigh_pattern = "^[^%s<][^<=]",
            register = { cr = false },
          })
          require("mini.pairs").map_buf(args.buf, "i", ">", {
            action = "close",
            pair = "<>",
            register = { cr = false },
          })
        end
      '';
    }
  ];
}
