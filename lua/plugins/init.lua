return {
  -- 格式化
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = require "configs.conform",
  },

  -- LSP
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- Python 虚拟环境选择器
  {
    "linux-cultist/venv-selector.nvim",
    branch = "regexp",
    dependencies = { "neovim/nvim-lspconfig", "nvim-telescope/telescope.nvim" },
    cmd = { "VenvSelect", "VenvSelectCached" },
    opts = {
      name = { ".venv", "venv", ".env", "env" },
    },
    keys = {
      { "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select Python venv" },
    },
  },

  -- Markdown 浏览器预览
  {
    "iamcco/markdown-preview.nvim",
    ft = { "markdown" },
    build = "cd app && npm install",
    cmd = { "MarkdownPreview", "MarkdownPreviewStop" },
    keys = {
      { "<leader>mp", "<cmd>MarkdownPreview<cr>", desc = "Markdown Preview" },
    },
  },

  -- Minimap (代码缩略图) - 已禁用
  -- {
  --   "echasnovski/mini.map",
  --   event = "BufReadPost",
  --   config = function()
  --     local map = require "mini.map"
  --     map.setup {
  --       integrations = {
  --         map.gen_integration.builtin_search(),
  --         map.gen_integration.gitsigns(),
  --         map.gen_integration.diagnostic(),
  --       },
  --       window = {
  --         width = 10,
  --         winblend = 50,
  --       },
  --     }
  --     vim.api.nvim_create_autocmd("BufEnter", {
  --       callback = function()
  --         if vim.bo.buftype == "" then
  --           map.open()
  --         end
  --       end,
  --     })
  --   end,
  --   keys = {
  --     { "<leader>mm", function() require("mini.map").toggle() end, desc = "Toggle Minimap" },
  --   },
  -- },

  -- Scrollbar (滚动条)
  {
    "petertriho/nvim-scrollbar",
    event = "BufReadPost",
    opts = {
      handle = {
        color = "#565f89",  -- 滚动条手柄颜色
        blend = 0,          -- 不透明
      },
      marks = {
        Search = { color = "#ff9e64" },
        Error = { color = "#ff5555" },
        Warn = { color = "#ffb86c" },
        Info = { color = "#8be9fd" },
        Hint = { color = "#50fa7b" },
        Misc = { color = "#bd93f9" },
        GitAdd = { color = "#50fa7b" },
        GitChange = { color = "#ffb86c" },
        GitDelete = { color = "#ff5555" },
      },
    },
  },

  -- Tabout (Tab 跳出括号/引号)
  {
    "abecodes/tabout.nvim",
    event = "InsertEnter",
    dependencies = { "nvim-treesitter/nvim-treesitter", "hrsh7th/nvim-cmp" },
    opts = {
      tabkey = "",              -- 禁用默认按键
      backwards_tabkey = "",    -- 禁用默认按键
      act_as_tab = false,
      act_as_shift_tab = false,
      enable_backwards = true,
      completion = false,
      tabouts = {
        { open = "'", close = "'" },
        { open = '"', close = '"' },
        { open = "`", close = "`" },
        { open = "(", close = ")" },
        { open = "[", close = "]" },
        { open = "{", close = "}" },
        { open = "<", close = ">" },
      },
      ignore_beginning = true,
      exclude = {},
    },
    keys = {
      { "k<Tab>", "<Plug>(TaboutMulti)", mode = "i", desc = "Tabout forward" },
      { "k<S-Tab>", "<Plug>(TaboutBackMulti)", mode = "i", desc = "Tabout backward" },
    },
  },

  -- Treesitter 语法高亮
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        -- 编辑器
        "vim", "vimdoc", "query", "regex",

        -- 系统编程
        "c", "cpp", "rust",

        -- 脚本语言
        "python", "lua", "bash",

        -- 构建工具
        "make", "cmake", "ninja", "meson",

        -- 配置文件
        "toml", "yaml", "json", "jsonc", "ini",

        -- 文档
        "markdown", "markdown_inline",

        -- 容器/DevOps
        "dockerfile",

        -- Git
        "git_config", "gitcommit", "gitignore", "diff",
      },
    },
  },
}
