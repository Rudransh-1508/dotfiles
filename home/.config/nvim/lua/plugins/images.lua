-- Images in the terminal: opening a png, jpg, gif, webp, or similar file
-- (also from the file tree) shows the picture, and images linked in Markdown
-- draw inline. Uses the Kitty graphics protocol (Ghostty, and Herdr with
-- [experimental] kitty_graphics); ImageMagick converts the non-png formats.
return {
  {
    "folke/snacks.nvim",
    opts = {
      image = { enabled = true },
    },
  },
}
