require("core.python_host")
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("core.options")
require("core.leader")
require("core.keymaps")
require("core.rtl").setup()
require("core.autocmds")
require("core.diagnostic_config")
require("core.lazy")
