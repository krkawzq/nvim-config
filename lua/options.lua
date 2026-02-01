require "nvchad.options"

-- 相对行号
vim.o.relativenumber = true

-- 检测运行环境
local is_wsl = vim.fn.has "wsl" == 1 or (vim.fn.has "unix" == 1 and vim.fn.filereadable "/proc/sys/fs/binfmt_misc/WSLInterop" == 1)
local is_windows = vim.fn.has "win32" == 1 or vim.fn.has "win64" == 1
local is_neovide = vim.g.neovide ~= nil

-- 剪贴板配置（根据环境自动选择）
if is_wsl then
  -- WSL 环境：使用 win32yank
  vim.g.clipboard = {
    name = "win32yank-wsl",
    copy = {
      ["+"] = "win32yank.exe -i --crlf",
      ["*"] = "win32yank.exe -i --crlf",
    },
    paste = {
      ["+"] = "win32yank.exe -o --lf",
      ["*"] = "win32yank.exe -o --lf",
    },
    cache_enabled = 0,
  }
elseif is_windows then
  -- Windows 原生：使用系统剪贴板（默认即可）
  vim.o.clipboard = "unnamedplus"
end

-- Neovide 专属配置
if is_neovide then
  -- 终端使用登录 shell（加载 profile）
  if is_wsl or vim.fn.has("unix") == 1 then
    vim.o.shell = "zsh --login"
  elseif is_windows then
    vim.o.shell = "pwsh"
    vim.o.shellcmdflag = "-NoLogo -ExecutionPolicy RemoteSigned -Command"
    vim.o.shellquote = ""
    vim.o.shellxquote = ""
  end

  -- 字体设置
  vim.o.guifont = "JetBrainsMono Nerd Font:h12"
  vim.g.neovide_scale_factor = 1.0

  -- 窗口设置
  vim.g.neovide_opacity = 0.9              -- 窗口不透明
  vim.g.neovide_normal_opacity = 0.9       -- 背景不透明
  vim.g.neovide_padding_top = 5
  vim.g.neovide_padding_bottom = 5
  vim.g.neovide_padding_left = 5
  vim.g.neovide_padding_right = 5
  vim.g.neovide_remember_window_size = true
  vim.g.neovide_fullscreen = false

  -- 浮动窗口（保持透明/模糊效果）
  vim.g.neovide_floating_blur_amount_x = 2.0
  vim.g.neovide_floating_blur_amount_y = 2.0
  vim.g.neovide_floating_shadow = true
  vim.g.neovide_floating_corner_radius = 0.3

  -- 光标动画
  vim.g.neovide_cursor_animation_length = 0.08
  vim.g.neovide_cursor_trail_size = 0.5
  vim.g.neovide_cursor_antialiasing = true
  vim.g.neovide_cursor_animate_in_insert_mode = true
  vim.g.neovide_cursor_animate_command_line = true
  vim.g.neovide_cursor_smooth_blink = true

  -- 光标粒子特效 - pixiedust（像素尘）
  vim.g.neovide_cursor_vfx_mode = "pixiedust"
  vim.g.neovide_cursor_vfx_opacity = 200.0
  vim.g.neovide_cursor_vfx_particle_lifetime = 1.2
  vim.g.neovide_cursor_vfx_particle_density = 7.0
  vim.g.neovide_cursor_vfx_particle_speed = 10.0

  -- 滚动动画
  vim.g.neovide_scroll_animation_length = 0.3
  vim.g.neovide_scroll_animation_far_lines = 1

  -- 隐藏鼠标
  vim.g.neovide_hide_mouse_when_typing = true

  -- 主题跟随系统
  vim.g.neovide_theme = "auto"

  -- 智能 IME：只在 Insert 模式和搜索时启用中文输入法
  -- Normal/Visual 模式自动切换为英文
  vim.g.neovide_input_ime = false  -- 默认关闭

  local ime_group = vim.api.nvim_create_augroup("neovide_ime", { clear = true })

  vim.api.nvim_create_autocmd({ "InsertEnter" }, {
    group = ime_group,
    pattern = "*",
    callback = function()
      vim.g.neovide_input_ime = true
    end,
  })

  vim.api.nvim_create_autocmd({ "InsertLeave" }, {
    group = ime_group,
    pattern = "*",
    callback = function()
      vim.g.neovide_input_ime = false
    end,
  })

  vim.api.nvim_create_autocmd({ "CmdlineEnter" }, {
    group = ime_group,
    pattern = "[/\\?]",  -- 搜索模式
    callback = function()
      vim.g.neovide_input_ime = true
    end,
  })

  vim.api.nvim_create_autocmd({ "CmdlineLeave" }, {
    group = ime_group,
    pattern = "[/\\?]",
    callback = function()
      vim.g.neovide_input_ime = false
    end,
  })
end
