{
  # Set nvim's colorscheme.
  vim.theme = {
    enable = true;
    name = "catppuccin";
    style = "auto";
  };

  # Show notifications in the corner.
  vim.visuals.fidget-nvim.enable = true;

  # Use a better statusline.
  vim.statusline.lualine.enable = true;

  # Show file changes in gutter.
  vim.git.gitsigns.enable = true;
}
