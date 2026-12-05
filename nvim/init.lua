vim.env.CC = "clang"
-- Base configuration
require("config.options")
require("config.keymaps")

-- Plugins (order matters: colorscheme last so it can override highlights)
require("plugins.oil")
require("plugins.blink")
require("plugins.lsp")
require("plugins.flash")
require("plugins.snacks")
require("plugins.conform")
require("plugins.diagnostics")
require("plugins.autotag")
require("plugins.treesitter")
require("plugins.rust")
require("plugins.comment")
require("plugins.colorscheme")
