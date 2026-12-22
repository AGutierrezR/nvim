-- https://github.com/folke/flash.nvim
-- https://github.com/rlane/pounce.nvim

-- Pounce is a motion plugin similar to EasyMotion, Sneak, Hop, and Lightspeed. It's based on incremental fuzzy search
return {
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    ---@type Flash.Config
    opts = {
      modes = {
        char = { enabled = false },
      },
    },
    keys = {
      {
        "gjj",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump({
            search = {
              mode = function(str)
                return "\\<" .. str
              end,
            },
          })
        end,
        desc = "Flash",
      },
      { "gjr", mode = { "n", "x", "o" }, function() require("flash").jump({ continue = true }) end, desc = "Flash repeat last search" },
      -- { "zk", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash", },
      { "gjt", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter", },
      -- Remote Flash: operator-pending, applies operator to a remote target
      -- (e.g. `yr`, `dr`, `cr`).
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash", },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search", },
      { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search", },
      {
        "gjl",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump({
            search = { mode = "search", max_length = 0 },
            label = { after = { 0, 0 } },
            pattern = "^"
          })
        end,
        desc = "Flash jump to line",
      },

      {
        "<c-space>", 
        mode = { "n", "x", "o" }, 
        function()
          require("flash").treesitter({
            actions = {
              ["<c-space>"] = "next",
              ["<BS>"] = "prev"
            }
          })
        end,
        desc = "Treesitter incremental selection" }
      },
  },
  {
    "rlane/pounce.nvim",
    enabled = false,
    event = "LazyFile",
    opts = {},
    keys = {
      { "gjj", "<cmd>Pounce<CR>", mode = { "n", "x", "o" }, desc = "Pounce" },
      { "gjr", "<cmd>PounceRepeat<CR>", mode = { "n", "x", "o" }, desc = "Pounce Repeat" },
    },
  },
}

