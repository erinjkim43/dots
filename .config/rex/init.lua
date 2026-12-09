-- Migrated from tmux (~/.tmux.conf) and Herdr (~/.config/herdr/config.toml).
-- Where both bound a key, tmux's binding is kept.

-- Prefix ctrl+b; pressed twice, it reaches the program in the pane.
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- tmux
rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>r", "client.config.reload")
rex.bind("ctrl+b>j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+b>k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+b>l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+b>h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+b>m", "pane.zoom")

-- tmux bind -r: ctrl+b ctrl+r enters repeat mode; enter or escape leaves.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/m", "pane.zoom")

-- Herdr
rex.bind("ctrl+b>z", "pane.zoom")
rex.bind("ctrl+b>x", "pane.close")

rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("ctrl+b>shift+r", "client.mode.enter", { name = "resize" })
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })

rex.bind("ctrl+alt+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+alt+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+alt+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+alt+l", "pane.focus", { direction = "right" })

rex.bind("ctrl+b>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+b>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+b>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+b>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+b>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+b>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+b>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+b>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+b>9", "client.tab.goto", { index = 9 })
rex.bind("cmd+1", "client.tab.goto", { index = 1 })
rex.bind("cmd+2", "client.tab.goto", { index = 2 })
rex.bind("cmd+3", "client.tab.goto", { index = 3 })
rex.bind("cmd+4", "client.tab.goto", { index = 4 })
rex.bind("cmd+5", "client.tab.goto", { index = 5 })
rex.bind("cmd+6", "client.tab.goto", { index = 6 })
rex.bind("cmd+7", "client.tab.goto", { index = 7 })
rex.bind("cmd+8", "client.tab.goto", { index = 8 })
rex.bind("cmd+9", "client.tab.goto", { index = 9 })

rex.bind("ctrl+b>t", "client.tab.new")
rex.bind("ctrl+b>c", "client.tab.new")

-- Floating nvim and lazygit at 90% of the window, opened in the focused pane's
-- directory. The foreground process's cwd is where a running program such as
-- claude was started; the shell's reported pwd is the fallback.
local function pane_dir()
  local t = "com.superlogical.terminal"
  local p = rex.block.call(t, "process", {})
  if p and p.foreground and p.foreground.cwd then return p.foreground.cwd end
  local w = rex.block.call(t, "pwd", {})
  if w and w.pwd then
    local path = w.pwd:gsub("^file://[^/]*", "")
    return (path:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end))
  end
end

-- The float closes when the program exits.
local function float_program(ctx, program)
  local dir = ctx.block_id and pane_dir() or nil
  local layer, err = rex.session.new_layer{
    bounds = { 0.05, 0.05, 0.9, 0.9 },
    focus  = true,
    layout = rex.layout.block{
      flavor  = "com.superlogical.terminal.shell",
      options = { cwd = dir, command = { program } },
    },
  }
  if err ~= nil then error(err, 0) end
  return { layer_id = layer.layer_id, block_id = layer.block_ids[1], cwd = dir }
end

rex.action{
  name        = "float_nvim",
  title       = "Open nvim in Floating Pane",
  description = "Opens nvim at 90% of the window in the focused pane's directory.",
  keywords    = "editor vim float",
  run         = function(ctx) return float_program(ctx, "nvim") end,
}

rex.action{
  name        = "float_lazygit",
  title       = "Open lazygit in Floating Pane",
  description = "Opens lazygit at 90% of the window in the focused pane's directory.",
  keywords    = "git lg float",
  run         = function(ctx) return float_program(ctx, "lazygit") end,
}

rex.bind("ctrl+b>e", "float_nvim")
rex.bind("ctrl+b>g", "float_lazygit")
