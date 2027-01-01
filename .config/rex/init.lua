require("rex-worktrunk").setup{ base = "@", group = "tab" }
rex.bind("ctrl+space>g", "worktree")
rex.bind("ctrl+space>d", "worktree_remove")
require("rexdiff")
