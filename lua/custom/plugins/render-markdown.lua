-- render-markdown.nvim — in-buffer markdown rendering. Lazy-loaded on markdown
-- (and avante's chat sidebar, which uses the `Avante` filetype).
-- (treesitter + mini.nvim are already loaded eagerly in init.lua.)
require('custom.lazy').load {
  src = 'https://github.com/MeanderingProgrammer/render-markdown.nvim',
  ft = { 'markdown', 'Avante' },
  setup = function()
    require('render-markdown').setup {
      file_types = { 'markdown', 'Avante' },
      -- Keep the cursor line rendered instead of revealing the raw markdown.
      anti_conceal = { enabled = false },
      win_options = {
        concealcursor = { rendered = 'nc' },
      },
    }
  end,
}
