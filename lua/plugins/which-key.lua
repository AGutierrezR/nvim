-- https://github.com/folke/which-key.nvim

return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts_extend = { "spec" },
  opts = {
    preset = "helix",
    delay = 300,
    spec = {
      { "<leader>a", group = "+AI" },
      { "<leader>b", group = "+Buffers" },
      { "<leader>c", group = "+Code" },
      { "<leader>cl", group = "+LSP" },
      { "<leader>cy", group = "+Yarn" },
      { "<leader>d", group = "+Debug" },
      { "<leader>f", group = "+Files/Find" },
      { "<leader>fy", group = "+yank filepath" },
      { "<leader>g", group = "+Git" },
      { "<leader>gh", group = "Hunks" },
      { "<leader>h", group = "+Haunt" },
      { "<leader>o", group = "+Opencode" },
      { "<leader>Q", group = "+quit/session" },
      { "<leader>s", group = "+Search" },
      { "<leader>u", group = "+UI" },
      { "<leader>x", group = "+diagnostics/quickfix" },
      { "<leader><Tab>", group = "+Tabs" },
      { "[", group = "prev" },
      { "[`", desc = "Prev mark" },
      { "]", group = "next" },
      { "]`", desc = "Next mark" },
      { "g", group = "goto" },
      { "gj", group = "Flash" },
      { "s", group = "+Surround" },
      { "z", group = "fold" },
    },
    win = {
      height = {
        max = math.huge,
      },
    },
    plugins = {
      spelling = {
        enabled = false,
      },
    },
    icons = {
      rules = false,
      breadcrumb = "",
      separator = "󱦰",
      group = "󰹍 ",
    },
  },
  keys = {
    {
      "<C-w><space>",
      function()
        require("which-key").show({ keys = "<C-w>", loop = true })
      end,
      desc = "Window Hydra Mode (which-key)",
    },
  },
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)
  end,
}
