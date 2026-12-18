return {
    setup = function(_)
        require("other-nvim").setup({
            mappings = {
                "angular",
                "c",
                "rails",
                "golang",
                "laravel",
                "livewire",
                "python",
                "react",
                "rust",
                "elixir",
                "clojure",
                -- gleam
                -- source -> test (skip files that are already tests)
                {
                    pattern = function(file)
                        if file:match("_test%.gleam$") then
                            return nil
                        end
                        local root, mod = file:match("(.*)/src/(.*)%.gleam$")
                        if root then
                            return { root, mod }
                        end
                        return nil
                    end,
                    target = "%1/test/%2_test.gleam",
                    context = "test",
                },
                -- test -> source
                {
                    pattern = "(.*)/test/(.*)_test%.gleam$",
                    target = "%1/src/%2.gleam",
                    context = "source",
                },
            },
            showMissingFiles = true,
        })
    end
}
