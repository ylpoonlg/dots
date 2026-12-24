return {
    {
        "echasnovski/mini.ai",
        version = false,
        config = true,
    },
    {
        "folke/flash.nvim",
        event = "VeryLazy",
        keys = {
            { "<leader>s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
            { "<leader>S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
        },
    },
    {
        "kylechui/nvim-surround",
        event = "VeryLazy",
        config = function()
            require("nvim-surround").setup()
        end
    },
    {
        "nvim-mini/mini.comment",
        version = false,
        config = true,
    },
}
