#!/bin/zsh

if (( $+commands[starship] )); then
  eval "$(starship init zsh)"

  # Transient prompt: once a command is entered, collapse the prompt to just the symbol and drop the right side.
  typeset -g _starship_prompt _starship_rprompt
  zle-line-finish() {
    _starship_prompt=$PROMPT
    _starship_rprompt=$RPROMPT
    PROMPT="$(starship module character --status="$STARSHIP_CMD_STATUS")"
    RPROMPT=""
    zle .reset-prompt
  }
  zle -N zle-line-finish
  _starship_restore_prompt() {
    [[ -n $_starship_prompt ]] && { PROMPT=$_starship_prompt; RPROMPT=$_starship_rprompt }
  }
  autoload -Uz add-zsh-hook
  add-zsh-hook precmd _starship_restore_prompt
fi
