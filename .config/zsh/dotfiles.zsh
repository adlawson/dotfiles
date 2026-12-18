#!/bin/zsh

# Manage the bare dotfiles repo. Always runs git from $HOME, so paths are relative to $HOME.
dotfiles() {
  case $1 in
    install) dotfiles brew
             dotfiles git config --local status.showUntrackedFiles no && \
             dotfiles git submodule update --init && \
             vim +PlugInstall +qall ;;
    brew) shift; brew bundle --file="$HOME/.config/Brewfile" "$@" ;;
    git) shift; git -C "$HOME" --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" "$@" ;;
    *) git -C "$HOME" --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" "$@" ;;
  esac
}

_dotfiles() {
  local -a git_cmds=(add status commit diff log push pull fetch checkout restore rm mv reset stash branch show config submodule)
  local sub=$words[2]
  if (( CURRENT == 2 )); then
    _describe -t commands 'dotfiles command' '(install:"Install brew bundle, submodules and vim plugins" brew:"Run brew bundle on ~/.config/Brewfile" git:"Run git against the dotfiles repo")'
    compadd -a git_cmds
    return
  fi
  if [[ $sub == git ]]; then
    if (( CURRENT == 3 )); then compadd -a git_cmds; return; fi
    sub=$words[3]
  fi
  case $sub in
    add|rm|mv|restore|checkout|diff|show|reset) _files -W "$HOME" ;;
  esac
}
compdef _dotfiles dotfiles
