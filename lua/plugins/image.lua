return {
  "3rd/image.nvim",
  build = false, -- 不构建 luarocks 的 magick rock
  opts = {
    processor = "magick_cli",
    backend = "kitty", -- 也可以是 "ueberzug" 或 "sixel"
    integrations = {
      markdown = {
        enabled = true,
        only_render_image_at_cursor = false,
        filetypes = { "markdown", "vimwiki" },
      },
    },
    max_height_window_percentage = 50,
    window_overlap_clear_enabled = true,
    window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "snacks_notif", "scrollview", "scrollview_sign" },
  },
}
