-- Markdown reads rendered in the editor: headings, lists, tables, code blocks,
-- and checkboxes are drawn in place. Normal mode shows the whole file rendered,
-- the cursor line included; insert mode shows the raw text for editing.
-- Cmd+Shift+V opens the browser preview (see config/keymaps.lua).
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      render_modes = { "n", "c", "t" },
      anti_conceal = { enabled = false },
      checkbox = { enabled = true },
    },
  },
  -- No indent guides in prose: they drew a stray │ under each heading.
  {
    "folke/snacks.nvim",
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "markdown",
        callback = function(event)
          vim.b[event.buf].snacks_indent = false
        end,
      })
    end,
  },
  -- No markdownlint diagnostics, as in VS Code: its 80-column rule flags
  -- nearly every line of ordinary prose.
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.markdown = {}
    end,
  },
}
