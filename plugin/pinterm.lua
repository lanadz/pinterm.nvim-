if vim.g.pinterm_loaded then return end
vim.g.pinterm_loaded = true

require("pinterm").setup()
