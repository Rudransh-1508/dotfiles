-- Always show the filename tab, even with a single file.
-- The space above the file tree reads EXPLORER, like VS Code's sidebar title.
return {
  {
    "akinsho/bufferline.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.always_show_bufferline = true
      opts.options.offsets = {
        { filetype = "neo-tree", text = "  EXPLORER", highlight = "ExplorerTitle", text_align = "left" },
        { filetype = "snacks_layout_box" },
      }
    end,
  },
}
