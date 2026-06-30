vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local api = require('nvim-tree.api')
local Event = api.events.Event

api.events.subscribe(Event.TreeOpen, function()
  api.tree.expand_all()
end)

local function opvert_on_attach(bufnr)
  local function opts(desc)
    return { desc = 'nvim-tree: ' .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
  end
  
  api.map.on_attach.default(bufnr)

  vim.keymap.set('n', '<Leader>nv', api.node.open.vertical, opts('Open: Vertical split'))
end

require('nvim-tree').setup({
  on_attach = overt_on_attach,
  filters = {
    dotfiles = false,
    git_clean = false,
    no_buffer = false,
    custom = {
      "node_modules",
      "\\.cache",
      "\\.git",
    },
  },
  actions = {
    open_file = {
      quit_on_open = true,
    }
  },
  view = {
    number = true,
    relativenumber = true,
  },
})

vim.keymap.set('n', '<Leader>nt', ':NvimTreeFindFileToggle<CR>')
