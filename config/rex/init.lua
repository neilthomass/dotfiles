-- tmux bindings from ~/.tmux.conf. Press Ctrl+B, release, then the next key.
-- Rex windows are tabs; panes are terminal blocks.
-- Theme and font are stored in Rex preferences, independently of this file.

-- Split the focused terminal below or to the right.
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>=", "pane.split", { direction = "right" })

-- Navigate panes with hjkl or arrows (tmux wraps at layout edges).
rex.bind("ctrl+b>h", "pane.focus", { direction = "left", wrap = true })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down", wrap = true })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up", wrap = true })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right", wrap = true })
rex.bind("ctrl+b>left", "pane.focus", { direction = "left", wrap = true })
rex.bind("ctrl+b>down", "pane.focus", { direction = "down", wrap = true })
rex.bind("ctrl+b>up", "pane.focus", { direction = "up", wrap = true })
rex.bind("ctrl+b>right", "pane.focus", { direction = "right", wrap = true })

-- Resize: Rex uses percentages of the split, rather than tmux's cell count.
rex.bind("ctrl+b>ctrl+h", "pane.resize", { direction = "left", amount = 5 })
rex.bind("ctrl+b>ctrl+j", "pane.resize", { direction = "down", amount = 5 })
rex.bind("ctrl+b>ctrl+k", "pane.resize", { direction = "up", amount = 5 })
rex.bind("ctrl+b>ctrl+l", "pane.resize", { direction = "right", amount = 5 })

-- Reload, close panes/windows, and create/cycle windows.
rex.bind("ctrl+b>r", "client.config.reload")
rex.bind("ctrl+b>x", "pane.close")
rex.bind("ctrl+b>shift+x", "client.tab.close")
rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("ctrl+b>n", "client.tab.next")
rex.bind("ctrl+b>p", "client.tab.previous")

-- Common tmux defaults, with one-based tab numbering.
for index = 1, 9 do
  rex.bind("ctrl+b>" .. index, "client.tab.goto", { index = index })
end
rex.bind("ctrl+b>z", "pane.zoom")
rex.bind("ctrl+b>o", "pane.focus_next")
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- Rex has no tmux-style timed bind -r table. Keep an explicit repeat mode:
-- Ctrl+B Ctrl+R enters; Ctrl+hjkl resize, n/p cycle tabs; Escape/Enter leaves.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/ctrl+h", "pane.resize", { direction = "left", amount = 5 })
rex.bind("repeat/ctrl+j", "pane.resize", { direction = "down", amount = 5 })
rex.bind("repeat/ctrl+k", "pane.resize", { direction = "up", amount = 5 })
rex.bind("repeat/ctrl+l", "pane.resize", { direction = "right", amount = 5 })
rex.bind("repeat/n", "client.tab.next")
rex.bind("repeat/p", "client.tab.previous")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/enter", "client.mode.exit")

-- tmux's TERM, history-limit, escape-time, focus-events and TPM plugins are
-- tmux-specific and are not injected into Rex's terminal environment.
-- Native Rex mouse selection and clipboard commands remain available.
