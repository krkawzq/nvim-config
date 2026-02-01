local options = {
  formatters_by_ft = {
    -- 系统编程
    c = { "clang-format" },
    cpp = { "clang-format" },
    rust = { "rustfmt" },

    -- 脚本语言
    python = { "ruff_format", "ruff_organize_imports" },
    lua = { "stylua" },
    sh = { "shfmt" },
    bash = { "shfmt" },

    -- 构建工具
    cmake = { "cmake_format" },

    -- 配置文件
    toml = { "taplo" },
    yaml = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },

    -- 文档
    markdown = { "prettier" },
  },

  format_on_save = {
    timeout_ms = 1000,
    lsp_fallback = true,
  },
}

return options
