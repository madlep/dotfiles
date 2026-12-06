vim.loader.enable()

local user_local_success, user_local = pcall(require, "user.local")

if user_local_success then
    user_local.before_config()
end

require("user.options")

-- migrate from packer -> vim.pack
require("user.packages")

-- colorscheme
require("user.colorscheme")


-- regular setup
require("user.autocmds")
require("user.diagnostic")
require("user.filetype")
require("user.folding")
require("user.highlights")
require("user.lsp")
require("user.keymaps")
require("user.commands")
require("user.preview")
require("user.obsidian")

if user_local_success then
    user_local.after_config()
end
