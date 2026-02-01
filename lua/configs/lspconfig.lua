require("nvchad.configs.lspconfig").defaults()

-- 按照官方 Recipes 推荐的 Clean Lspconfig syntax
local servers = {
  -- C/C++
  clangd = {
    cmd = {
      "clangd",
      "--background-index",
      "--clang-tidy",
      "--header-insertion=iwyu",
      "--completion-style=detailed",
      "--function-arg-placeholders",
      "--fallback-style=llvm",
    },
  },

  -- Rust
  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        cargo = { allFeatures = true },
        check = { command = "clippy" },
        procMacro = { enable = true },
      },
    },
  },

  -- Python
  pyright = {
    settings = {
      python = {
        analysis = {
          autoSearchPaths = true,
          typeCheckingMode = "basic",
        },
      },
    },
  },

  -- Lua (Neovim 配置开发)
  lua_ls = {
    settings = {
      Lua = {
        diagnostics = { globals = { "vim" } },
        workspace = { checkThirdParty = false },
      },
    },
  },

  -- Shell
  bashls = {},

  -- 构建工具
  neocmake = {},

  -- 配置文件
  taplo = {},  -- TOML
  jsonls = {}, -- JSON
  yamlls = {   -- YAML
    settings = {
      yaml = {
        schemas = {
          ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
        },
      },
    },
  },

  -- 文档
  marksman = {}, -- Markdown

  -- 容器
  dockerls = {},
  docker_compose_language_service = {},
}

for name, opts in pairs(servers) do
  vim.lsp.config(name, opts)
end

vim.lsp.enable(vim.tbl_keys(servers))
