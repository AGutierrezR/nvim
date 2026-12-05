-- https://github.com/folke/which-key.nvim

return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts_extend = { "spec" },
  opts = {
    preset = "helix",
    delay = 300,
    spec = {
      { "<leader>g", group = "+Git" },
      { "<leader>gh", group = "hunks" },
      { "[`", desc = "Prev mark" },
      { "]`", desc = "Next mark" },
      { "<leader>a", group = "+AI" },
      { "<leader>o", group = "+Opencode" },
      { "<leader>fy", group = "+yank filepath" },
      { "<leader>c", group = "+Code" },
      { "<leader>cl", group = "+LSP" },
      { "<leader>cy", group = "+Yarn" },
      { "<leader>s", group = "+Search" },
      { "<leader>u", group = "+UI" },
      { "<leader><Tab>", group = "+Tabs" },
      { "<leader>f", group = "+Files/Find" },
      { "<leader>b", group = "+Buffers" },
      { "<leader>x", group = "+diagnostics/quickfix" },
      { "<leader>Q", group = "+quit/session" },
      { "<leader>h", group = "+haunt" },
      { "[", group = "prev" },
      { "]", group = "next" },
      { "g", group = "goto" },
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
