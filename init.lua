rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
----rex.bind("ctrl+a>|", "pane.split", { direction = "right" })
--rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
--rex.bind("ctrl+a>r", "client.config.reload")
--
rex.bind("ctrl+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+l", "pane.focus", { direction = "right" })
--
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
--
rex.bind("ctrl+a>j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/j", "pane.resize", { amount = l, direction = "down" })
rex.bind("ctrl+a>k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+a>l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+a>h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+a>m", "pane.zoom")
rex.bind("repeat/m", "pane.zoom")
local data = os.getenv("XDG_DATA_HOME") or (os.getenv("HOME") .. "/.local/share")
local plugin = data .. "/nvim/lazy/rex-navigator.nvim"

local ok, err = pcall(function()
  dofile(plugin .. "/rex/navigator.lua").setup()
end)
if not ok then
  rex.log("warn", "rex-navigator not loaded: " .. tostring(err))
end
