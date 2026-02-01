require "nvchad.mappings"

local map = vim.keymap.set
local nomap = vim.keymap.del

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "kj", "<ESC>")

-- 删除原有映射
nomap("n", "<leader>th")  -- 原主题选择
nomap("n", "<leader>v")   -- 原垂直终端
nomap("n", "<leader>h")   -- 原水平终端

-- 重新映射
map("n", "<leader>tth", function()
  require("nvchad.themes").open()
end, { desc = "telescope nvchad themes" })

map("n", "<leader>tv", function()
  require("nvchad.term").new { pos = "vsp" }
end, { desc = "terminal new vertical term" })

map("n", "<leader>th", function()
  require("nvchad.term").new { pos = "sp" }
end, { desc = "terminal new horizontal term" })

-- 鼠标侧键跳转（类似 VSCode）
map("n", "<X1Mouse>", "<C-o>", { desc = "Jump to previous position" })
map("n", "<X2Mouse>", "<C-i>", { desc = "Jump to next position" })

-- Neovide 透明度切换
if vim.g.neovide then
  local transparency_enabled = true  -- 默认开启（因为 options.lua 设置了 0.9）
  map("n", "<leader>st", function()
    transparency_enabled = not transparency_enabled
    if transparency_enabled then
      vim.g.neovide_opacity = 0.9
      vim.g.neovide_normal_opacity = 0.9
    else
      vim.g.neovide_opacity = 1.0
      vim.g.neovide_normal_opacity = 1.0
    end
  end, { desc = "Switch Neovide transparency" })
end
