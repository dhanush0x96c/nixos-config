_:

{
  plugins.snacks.settings.image = {
    enabled = true;
  };

  # Zellij 0.45+ supports direct Kitty graphics placement (like yazi / kitten icat),
  # but not Kitty Unicode placeholders (U=1), and snacks.nvim still hardcodes zellij
  # as unsupported. Override detection using snacks' wezterm profile
  # (supported = true, placeholders = false).
  extraConfigLuaPre = ''
    vim.env.SNACKS_ZELLIJ = "0"
    if vim.env.ZELLIJ then
      vim.env.SNACKS_WEZTERM = "1"
    end
  '';
}
