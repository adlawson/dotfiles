#!/bin/sh
# Claude Code status line - renders the starship right prompt (path + git info)
# so it always matches the shell prompt configured in ~/.config/starship.toml

input=$(cat)
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd')

cd "$cwd" 2>/dev/null || exit 0
starship prompt --right
