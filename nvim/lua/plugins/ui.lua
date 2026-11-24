-- Colorscheme, icons, statusline, and which-key
require('transparent').setup({
  exclude_groups = function()
    return vim.g.transparent_enabled and {'CursorLine', 'CursorLineNr'} or {}
  end
})

-- Colorscheme (swap to catppuccin/nvim anytime if preferred)
require('gruvbox').setup({
  -- transparent_mode = true,
})
vim.cmd.colorscheme('gruvbox')

-- Statusline
local function lsp_clients()
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  if #clients == 0 then
    return ''
  end
  local names = vim.tbl_map(function(client)
    return client.name
  end, clients)
  return ' ' .. table.concat(names, ', ')
end

require('lualine').setup({
  options = {
    theme = 'gruvbox',
    globalstatus = true,
    component_separators = { left = '│', right = '│' },
    section_separators = { left = '', right = '' },
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch', 'diff', 'diagnostics' },
    lualine_c = { { 'filename', path = 1 } },
    lualine_x = {
      {
        function() return require('noice').api.status.mode.get() end,
        cond = function() return package.loaded['noice'] and require('noice').api.status.mode.has() end,
        color = { fg = '#ff9e64' },
      },
      lsp_clients,
      'encoding',
      'fileformat',
      'filetype',
    },
    lualine_y = { 'progress' },
    lualine_z = { 'location' },
  },
})
