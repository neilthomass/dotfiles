-- Migrated terminal bindings. cmd+k retains the Rex session picker.
-- tmux: supplied translations, with an explicit repeat mode.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>=", "pane.split", { direction = "right" })
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+b>left", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>down", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>up", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>right", "pane.focus", { direction = "right" })
rex.bind("ctrl+b>ctrl+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/ctrl+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+b>ctrl+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/ctrl+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+b>ctrl+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/ctrl+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+b>ctrl+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/ctrl+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+b>r", "client.config.reload")
rex.bind("ctrl+b>x", "pane.close")
rex.bind("ctrl+b>shift+x", "client.tab.close")
rex.bind("ctrl+b>n", "client.tab.next")
rex.bind("repeat/n", "client.tab.next")
rex.bind("ctrl+b>p", "client.tab.previous")
rex.bind("repeat/p", "client.tab.previous")
rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- Zellij: only explicit bindings (clear-defaults=true).
rex.action{
  name  = "then_normal",
  title = "Run an action and return to normal mode",
  args  = { action = "string", args = "object?" },
  run   = function(ctx, args)
    rex.client.queue(args.action, args.args or {})
    rex.client.queue("client.mode.exit_all")
  end,
}
rex.mode("locked", { exclusive = true })
rex.mode("pane", { exclusive = true })
rex.mode("tab", { exclusive = true })
rex.mode("resize", { exclusive = true })
rex.mode("move", { exclusive = true })
rex.mode("scroll", { exclusive = true })
rex.mode("search", { exclusive = true })
rex.mode("session", { exclusive = true })
rex.mode("entersearch", { exclusive = true })
rex.mode("renametab", { exclusive = true })
rex.mode("renamepane", { exclusive = true })
rex.mode("tmux", { exclusive = true })

-- ~/.config/zellij/config.kdl:3
rex.bind("locked/ctrl+g", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:6
rex.bind("pane/left", "pane.focus", { direction = "left" })

-- ~/.config/zellij/config.kdl:7
rex.bind("pane/down", "pane.focus", { direction = "down" })

-- ~/.config/zellij/config.kdl:8
rex.bind("pane/up", "pane.focus", { direction = "up" })

-- ~/.config/zellij/config.kdl:9
rex.bind("pane/right", "pane.focus", { direction = "right" })

-- ~/.config/zellij/config.kdl:11
rex.bind("pane/d", "then_normal", { action = "pane.split", args = { direction = "down" } })

-- ~/.config/zellij/config.kdl:13
rex.bind("pane/f", "then_normal", { action = "pane.zoom" })

-- ~/.config/zellij/config.kdl:14
rex.bind("pane/h", "pane.focus", { direction = "left" })

-- ~/.config/zellij/config.kdl:16
rex.bind("pane/j", "pane.focus", { direction = "down" })

-- ~/.config/zellij/config.kdl:17
rex.bind("pane/k", "pane.focus", { direction = "up" })

-- ~/.config/zellij/config.kdl:18
rex.bind("pane/l", "pane.focus", { direction = "right" })

-- ~/.config/zellij/config.kdl:19
rex.bind("pane/n", "then_normal", { action = "pane.split.auto" })

-- ~/.config/zellij/config.kdl:21
rex.bind("pane/ctrl+p", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:22
rex.bind("pane/r", "then_normal", { action = "pane.split", args = { direction = "right" } })

-- ~/.config/zellij/config.kdl:28
rex.bind("tab/left", "client.tab.previous")

-- ~/.config/zellij/config.kdl:29
rex.bind("tab/down", "client.tab.next")

-- ~/.config/zellij/config.kdl:30
rex.bind("tab/up", "client.tab.previous")

-- ~/.config/zellij/config.kdl:31
rex.bind("tab/right", "client.tab.next")

-- ~/.config/zellij/config.kdl:32
rex.bind("tab/1", "then_normal", { action = "client.tab.goto", args = { index = 1 } })

-- ~/.config/zellij/config.kdl:33
rex.bind("tab/2", "then_normal", { action = "client.tab.goto", args = { index = 2 } })

-- ~/.config/zellij/config.kdl:34
rex.bind("tab/3", "then_normal", { action = "client.tab.goto", args = { index = 3 } })

-- ~/.config/zellij/config.kdl:35
rex.bind("tab/4", "then_normal", { action = "client.tab.goto", args = { index = 4 } })

-- ~/.config/zellij/config.kdl:36
rex.bind("tab/5", "then_normal", { action = "client.tab.goto", args = { index = 5 } })

-- ~/.config/zellij/config.kdl:37
rex.bind("tab/6", "then_normal", { action = "client.tab.goto", args = { index = 6 } })

-- ~/.config/zellij/config.kdl:38
rex.bind("tab/7", "then_normal", { action = "client.tab.goto", args = { index = 7 } })

-- ~/.config/zellij/config.kdl:39
rex.bind("tab/8", "then_normal", { action = "client.tab.goto", args = { index = 8 } })

-- ~/.config/zellij/config.kdl:40
rex.bind("tab/9", "then_normal", { action = "client.tab.goto", args = { index = 9 } })

-- ~/.config/zellij/config.kdl:43
rex.bind("tab/b", "then_normal", { action = "pane.move_to_new_tab" })

-- ~/.config/zellij/config.kdl:44
rex.bind("tab/h", "client.tab.previous")

-- ~/.config/zellij/config.kdl:45
rex.bind("tab/j", "client.tab.next")

-- ~/.config/zellij/config.kdl:46
rex.bind("tab/k", "client.tab.previous")

-- ~/.config/zellij/config.kdl:47
rex.bind("tab/l", "client.tab.next")

-- ~/.config/zellij/config.kdl:48
rex.bind("tab/n", "then_normal", { action = "client.tab.new" })

-- ~/.config/zellij/config.kdl:51
rex.bind("tab/ctrl+t", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:52
rex.bind("tab/x", "then_normal", { action = "client.tab.close" })

-- ~/.config/zellij/config.kdl:56
rex.bind("resize/left", "pane.resize", { direction = "left" })

-- ~/.config/zellij/config.kdl:57
rex.bind("resize/down", "pane.resize", { direction = "down" })

-- ~/.config/zellij/config.kdl:58
rex.bind("resize/up", "pane.resize", { direction = "up" })

-- ~/.config/zellij/config.kdl:59
rex.bind("resize/right", "pane.resize", { direction = "right" })

-- ~/.config/zellij/config.kdl:67
rex.bind("resize/h", "pane.resize", { direction = "left" })

-- ~/.config/zellij/config.kdl:68
rex.bind("resize/j", "pane.resize", { direction = "down" })

-- ~/.config/zellij/config.kdl:69
rex.bind("resize/k", "pane.resize", { direction = "up" })

-- ~/.config/zellij/config.kdl:70
rex.bind("resize/l", "pane.resize", { direction = "right" })

-- ~/.config/zellij/config.kdl:71
rex.bind("resize/ctrl+n", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:74
rex.bind("move/left", "pane.move", { direction = "left" })

-- ~/.config/zellij/config.kdl:75
rex.bind("move/down", "pane.move", { direction = "down" })

-- ~/.config/zellij/config.kdl:76
rex.bind("move/up", "pane.move", { direction = "up" })

-- ~/.config/zellij/config.kdl:77
rex.bind("move/right", "pane.move", { direction = "right" })

-- ~/.config/zellij/config.kdl:78
rex.bind("move/h", "pane.move", { direction = "left" })

-- ~/.config/zellij/config.kdl:79
rex.bind("move/ctrl+h", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:80
rex.bind("move/j", "pane.move", { direction = "down" })

-- ~/.config/zellij/config.kdl:81
rex.bind("move/k", "pane.move", { direction = "up" })

-- ~/.config/zellij/config.kdl:82
rex.bind("move/l", "pane.move", { direction = "right" })

-- ~/.config/zellij/config.kdl:93
rex.bind("search/n", "client.find.next")

-- ~/.config/zellij/config.kdl:95
rex.bind("search/p", "client.find.previous")

-- ~/.config/zellij/config.kdl:113
rex.bind("session/ctrl+o", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:137
rex.bind("alt+left", "pane.focus", { direction = "left" })
rex.bind("pane/alt+left", "pane.focus", { direction = "left" })
rex.bind("tab/alt+left", "pane.focus", { direction = "left" })
rex.bind("resize/alt+left", "pane.focus", { direction = "left" })
rex.bind("move/alt+left", "pane.focus", { direction = "left" })
rex.bind("scroll/alt+left", "pane.focus", { direction = "left" })
rex.bind("search/alt+left", "pane.focus", { direction = "left" })
rex.bind("session/alt+left", "pane.focus", { direction = "left" })
rex.bind("entersearch/alt+left", "pane.focus", { direction = "left" })
rex.bind("renametab/alt+left", "pane.focus", { direction = "left" })
rex.bind("renamepane/alt+left", "pane.focus", { direction = "left" })
rex.bind("tmux/alt+left", "pane.focus", { direction = "left" })

-- ~/.config/zellij/config.kdl:138
rex.bind("alt+down", "pane.focus", { direction = "down" })
rex.bind("pane/alt+down", "pane.focus", { direction = "down" })
rex.bind("tab/alt+down", "pane.focus", { direction = "down" })
rex.bind("resize/alt+down", "pane.focus", { direction = "down" })
rex.bind("move/alt+down", "pane.focus", { direction = "down" })
rex.bind("scroll/alt+down", "pane.focus", { direction = "down" })
rex.bind("search/alt+down", "pane.focus", { direction = "down" })
rex.bind("session/alt+down", "pane.focus", { direction = "down" })
rex.bind("entersearch/alt+down", "pane.focus", { direction = "down" })
rex.bind("renametab/alt+down", "pane.focus", { direction = "down" })
rex.bind("renamepane/alt+down", "pane.focus", { direction = "down" })
rex.bind("tmux/alt+down", "pane.focus", { direction = "down" })

-- ~/.config/zellij/config.kdl:139
rex.bind("alt+up", "pane.focus", { direction = "up" })
rex.bind("pane/alt+up", "pane.focus", { direction = "up" })
rex.bind("tab/alt+up", "pane.focus", { direction = "up" })
rex.bind("resize/alt+up", "pane.focus", { direction = "up" })
rex.bind("move/alt+up", "pane.focus", { direction = "up" })
rex.bind("scroll/alt+up", "pane.focus", { direction = "up" })
rex.bind("search/alt+up", "pane.focus", { direction = "up" })
rex.bind("session/alt+up", "pane.focus", { direction = "up" })
rex.bind("entersearch/alt+up", "pane.focus", { direction = "up" })
rex.bind("renametab/alt+up", "pane.focus", { direction = "up" })
rex.bind("renamepane/alt+up", "pane.focus", { direction = "up" })
rex.bind("tmux/alt+up", "pane.focus", { direction = "up" })

-- ~/.config/zellij/config.kdl:140
rex.bind("alt+right", "pane.focus", { direction = "right" })
rex.bind("pane/alt+right", "pane.focus", { direction = "right" })
rex.bind("tab/alt+right", "pane.focus", { direction = "right" })
rex.bind("resize/alt+right", "pane.focus", { direction = "right" })
rex.bind("move/alt+right", "pane.focus", { direction = "right" })
rex.bind("scroll/alt+right", "pane.focus", { direction = "right" })
rex.bind("search/alt+right", "pane.focus", { direction = "right" })
rex.bind("session/alt+right", "pane.focus", { direction = "right" })
rex.bind("entersearch/alt+right", "pane.focus", { direction = "right" })
rex.bind("renametab/alt+right", "pane.focus", { direction = "right" })
rex.bind("renamepane/alt+right", "pane.focus", { direction = "right" })
rex.bind("tmux/alt+right", "pane.focus", { direction = "right" })

-- ~/.config/zellij/config.kdl:147
rex.bind("ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("pane/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("tab/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("resize/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("move/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("scroll/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("search/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("session/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("entersearch/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("renametab/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("renamepane/ctrl+g", "client.mode.enter", { name = "locked" })
rex.bind("tmux/ctrl+g", "client.mode.enter", { name = "locked" })

-- ~/.config/zellij/config.kdl:148
rex.bind("alt+h", "pane.focus", { direction = "left" })
rex.bind("pane/alt+h", "pane.focus", { direction = "left" })
rex.bind("tab/alt+h", "pane.focus", { direction = "left" })
rex.bind("resize/alt+h", "pane.focus", { direction = "left" })
rex.bind("move/alt+h", "pane.focus", { direction = "left" })
rex.bind("scroll/alt+h", "pane.focus", { direction = "left" })
rex.bind("search/alt+h", "pane.focus", { direction = "left" })
rex.bind("session/alt+h", "pane.focus", { direction = "left" })
rex.bind("entersearch/alt+h", "pane.focus", { direction = "left" })
rex.bind("renametab/alt+h", "pane.focus", { direction = "left" })
rex.bind("renamepane/alt+h", "pane.focus", { direction = "left" })
rex.bind("tmux/alt+h", "pane.focus", { direction = "left" })

-- ~/.config/zellij/config.kdl:149
rex.bind("alt+i", "client.tab.move", { direction = "backward" })
rex.bind("pane/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("tab/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("resize/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("move/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("scroll/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("search/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("session/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("entersearch/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("renametab/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("renamepane/alt+i", "client.tab.move", { direction = "backward" })
rex.bind("tmux/alt+i", "client.tab.move", { direction = "backward" })

-- ~/.config/zellij/config.kdl:150
rex.bind("alt+j", "pane.focus", { direction = "down" })
rex.bind("pane/alt+j", "pane.focus", { direction = "down" })
rex.bind("tab/alt+j", "pane.focus", { direction = "down" })
rex.bind("resize/alt+j", "pane.focus", { direction = "down" })
rex.bind("move/alt+j", "pane.focus", { direction = "down" })
rex.bind("scroll/alt+j", "pane.focus", { direction = "down" })
rex.bind("search/alt+j", "pane.focus", { direction = "down" })
rex.bind("session/alt+j", "pane.focus", { direction = "down" })
rex.bind("entersearch/alt+j", "pane.focus", { direction = "down" })
rex.bind("renametab/alt+j", "pane.focus", { direction = "down" })
rex.bind("renamepane/alt+j", "pane.focus", { direction = "down" })
rex.bind("tmux/alt+j", "pane.focus", { direction = "down" })

-- ~/.config/zellij/config.kdl:151
rex.bind("alt+k", "pane.focus", { direction = "up" })
rex.bind("pane/alt+k", "pane.focus", { direction = "up" })
rex.bind("tab/alt+k", "pane.focus", { direction = "up" })
rex.bind("resize/alt+k", "pane.focus", { direction = "up" })
rex.bind("move/alt+k", "pane.focus", { direction = "up" })
rex.bind("scroll/alt+k", "pane.focus", { direction = "up" })
rex.bind("search/alt+k", "pane.focus", { direction = "up" })
rex.bind("session/alt+k", "pane.focus", { direction = "up" })
rex.bind("entersearch/alt+k", "pane.focus", { direction = "up" })
rex.bind("renametab/alt+k", "pane.focus", { direction = "up" })
rex.bind("renamepane/alt+k", "pane.focus", { direction = "up" })
rex.bind("tmux/alt+k", "pane.focus", { direction = "up" })

-- ~/.config/zellij/config.kdl:152
rex.bind("alt+l", "pane.focus", { direction = "right" })
rex.bind("pane/alt+l", "pane.focus", { direction = "right" })
rex.bind("tab/alt+l", "pane.focus", { direction = "right" })
rex.bind("resize/alt+l", "pane.focus", { direction = "right" })
rex.bind("move/alt+l", "pane.focus", { direction = "right" })
rex.bind("scroll/alt+l", "pane.focus", { direction = "right" })
rex.bind("search/alt+l", "pane.focus", { direction = "right" })
rex.bind("session/alt+l", "pane.focus", { direction = "right" })
rex.bind("entersearch/alt+l", "pane.focus", { direction = "right" })
rex.bind("renametab/alt+l", "pane.focus", { direction = "right" })
rex.bind("renamepane/alt+l", "pane.focus", { direction = "right" })
rex.bind("tmux/alt+l", "pane.focus", { direction = "right" })

-- ~/.config/zellij/config.kdl:153
rex.bind("alt+n", "pane.split.auto")
rex.bind("pane/alt+n", "pane.split.auto")
rex.bind("tab/alt+n", "pane.split.auto")
rex.bind("resize/alt+n", "pane.split.auto")
rex.bind("move/alt+n", "pane.split.auto")
rex.bind("scroll/alt+n", "pane.split.auto")
rex.bind("search/alt+n", "pane.split.auto")
rex.bind("session/alt+n", "pane.split.auto")
rex.bind("entersearch/alt+n", "pane.split.auto")
rex.bind("renametab/alt+n", "pane.split.auto")
rex.bind("renamepane/alt+n", "pane.split.auto")
rex.bind("tmux/alt+n", "pane.split.auto")

-- ~/.config/zellij/config.kdl:154
rex.bind("alt+o", "client.tab.move", { direction = "forward" })
rex.bind("pane/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("tab/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("resize/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("move/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("scroll/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("search/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("session/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("entersearch/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("renametab/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("renamepane/alt+o", "client.tab.move", { direction = "forward" })
rex.bind("tmux/alt+o", "client.tab.move", { direction = "forward" })

-- ~/.config/zellij/config.kdl:160
rex.bind("ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("pane/ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("tab/ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("resize/ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("scroll/ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("search/ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("session/ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("entersearch/ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("renametab/ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("renamepane/ctrl+h", "client.mode.enter", { name = "move" })
rex.bind("tmux/ctrl+h", "client.mode.enter", { name = "move" })

-- ~/.config/zellij/config.kdl:163
rex.bind("ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("pane/ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("tab/ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("resize/ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("move/ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("scroll/ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("search/ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("entersearch/ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("renametab/ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("renamepane/ctrl+o", "client.mode.enter", { name = "session" })
rex.bind("tmux/ctrl+o", "client.mode.enter", { name = "session" })

-- ~/.config/zellij/config.kdl:166
rex.bind("pane/ctrl+b", "client.mode.enter", { name = "tmux" })
rex.bind("tab/ctrl+b", "client.mode.enter", { name = "tmux" })
rex.bind("resize/ctrl+b", "client.mode.enter", { name = "tmux" })
rex.bind("move/ctrl+b", "client.mode.enter", { name = "tmux" })
rex.bind("session/ctrl+b", "client.mode.enter", { name = "tmux" })
rex.bind("entersearch/ctrl+b", "client.mode.enter", { name = "tmux" })
rex.bind("renametab/ctrl+b", "client.mode.enter", { name = "tmux" })
rex.bind("renamepane/ctrl+b", "client.mode.enter", { name = "tmux" })

-- ~/.config/zellij/config.kdl:169
rex.bind("ctrl+s", "client.mode.enter", { name = "scroll" })
rex.bind("pane/ctrl+s", "client.mode.enter", { name = "scroll" })
rex.bind("tab/ctrl+s", "client.mode.enter", { name = "scroll" })
rex.bind("resize/ctrl+s", "client.mode.enter", { name = "scroll" })
rex.bind("move/ctrl+s", "client.mode.enter", { name = "scroll" })
rex.bind("session/ctrl+s", "client.mode.enter", { name = "scroll" })
rex.bind("entersearch/ctrl+s", "client.mode.enter", { name = "scroll" })
rex.bind("renametab/ctrl+s", "client.mode.enter", { name = "scroll" })
rex.bind("renamepane/ctrl+s", "client.mode.enter", { name = "scroll" })
rex.bind("tmux/ctrl+s", "client.mode.enter", { name = "scroll" })

-- ~/.config/zellij/config.kdl:172
rex.bind("ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("pane/ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("resize/ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("move/ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("scroll/ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("search/ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("session/ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("entersearch/ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("renametab/ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("renamepane/ctrl+t", "client.mode.enter", { name = "tab" })
rex.bind("tmux/ctrl+t", "client.mode.enter", { name = "tab" })

-- ~/.config/zellij/config.kdl:175
rex.bind("ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("tab/ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("resize/ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("move/ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("scroll/ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("search/ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("session/ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("entersearch/ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("renametab/ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("renamepane/ctrl+p", "client.mode.enter", { name = "pane" })
rex.bind("tmux/ctrl+p", "client.mode.enter", { name = "pane" })

-- ~/.config/zellij/config.kdl:178
rex.bind("ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("pane/ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("tab/ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("move/ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("scroll/ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("search/ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("session/ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("entersearch/ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("renametab/ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("renamepane/ctrl+n", "client.mode.enter", { name = "resize" })
rex.bind("tmux/ctrl+n", "client.mode.enter", { name = "resize" })

-- ~/.config/zellij/config.kdl:181
rex.bind("pane/enter", "client.mode.exit_all")
rex.bind("tab/enter", "client.mode.exit_all")
rex.bind("resize/enter", "client.mode.exit_all")
rex.bind("move/enter", "client.mode.exit_all")
rex.bind("scroll/enter", "client.mode.exit_all")
rex.bind("search/enter", "client.mode.exit_all")
rex.bind("session/enter", "client.mode.exit_all")
rex.bind("renametab/enter", "client.mode.exit_all")
rex.bind("renamepane/enter", "client.mode.exit_all")
rex.bind("tmux/enter", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:184
rex.bind("pane/esc", "client.mode.exit_all")
rex.bind("tab/esc", "client.mode.exit_all")
rex.bind("resize/esc", "client.mode.exit_all")
rex.bind("move/esc", "client.mode.exit_all")
rex.bind("scroll/esc", "client.mode.exit_all")
rex.bind("search/esc", "client.mode.exit_all")
rex.bind("session/esc", "client.mode.exit_all")
rex.bind("tmux/esc", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:187
rex.bind("pane/x", "then_normal", { action = "pane.close" })
rex.bind("tmux/x", "then_normal", { action = "pane.close" })

-- ~/.config/zellij/config.kdl:204
rex.bind("scroll/ctrl+s", "client.mode.exit_all")
rex.bind("search/ctrl+s", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:208
rex.bind("entersearch/ctrl+c", "client.mode.enter", { name = "scroll" })

-- ~/.config/zellij/config.kdl:209
rex.bind("entersearch/esc", "client.mode.enter", { name = "scroll" })

-- ~/.config/zellij/config.kdl:210
rex.bind("entersearch/enter", "client.mode.enter", { name = "search" })

-- ~/.config/zellij/config.kdl:216
rex.bind("renametab/ctrl+c", "client.mode.exit_all")
rex.bind("renamepane/ctrl+c", "client.mode.exit_all")

-- ~/.config/zellij/config.kdl:225
rex.bind("tmux/left", "then_normal", { action = "pane.focus", args = { direction = "left" } })

-- ~/.config/zellij/config.kdl:226
rex.bind("tmux/down", "then_normal", { action = "pane.focus", args = { direction = "down" } })

-- ~/.config/zellij/config.kdl:227
rex.bind("tmux/up", "then_normal", { action = "pane.focus", args = { direction = "up" } })

-- ~/.config/zellij/config.kdl:228
rex.bind("tmux/right", "then_normal", { action = "pane.focus", args = { direction = "right" } })

-- ~/.config/zellij/config.kdl:230
rex.bind("tmux/shift+'", "then_normal", { action = "pane.split", args = { direction = "down" } })

-- ~/.config/zellij/config.kdl:231
rex.bind("tmux/shift+5", "then_normal", { action = "pane.split", args = { direction = "right" } })

-- ~/.config/zellij/config.kdl:232
rex.bind("tmux/,", "client.mode.enter", { name = "renametab" })

-- ~/.config/zellij/config.kdl:233
rex.bind("tmux/[", "client.mode.enter", { name = "scroll" })

-- ~/.config/zellij/config.kdl:234
rex.bind("tmux/ctrl+b", "then_normal", { action = "pane.send_key", args = { key = "ctrl+b" } })

-- ~/.config/zellij/config.kdl:235
rex.bind("tmux/c", "then_normal", { action = "client.tab.new" })

-- ~/.config/zellij/config.kdl:236
rex.bind("tmux/h", "then_normal", { action = "pane.focus", args = { direction = "left" } })

-- ~/.config/zellij/config.kdl:237
rex.bind("tmux/j", "then_normal", { action = "pane.focus", args = { direction = "down" } })

-- ~/.config/zellij/config.kdl:238
rex.bind("tmux/k", "then_normal", { action = "pane.focus", args = { direction = "up" } })

-- ~/.config/zellij/config.kdl:239
rex.bind("tmux/l", "then_normal", { action = "pane.focus", args = { direction = "right" } })

-- ~/.config/zellij/config.kdl:240
rex.bind("tmux/n", "then_normal", { action = "client.tab.next" })

-- ~/.config/zellij/config.kdl:241
rex.bind("tmux/o", "pane.focus_next")

-- ~/.config/zellij/config.kdl:242
rex.bind("tmux/p", "then_normal", { action = "client.tab.previous" })

-- ~/.config/zellij/config.kdl:243
rex.bind("tmux/z", "then_normal", { action = "pane.zoom" })
