local _, user_local = pcall(require, "user.local")

if user_local and user_local.obsidian_workspaces then
    require("obsidian").setup {
        legacy_commands = false, -- this will be removed in 4.0.0
        workspaces = user_local.obsidian_workspaces
    }
end
