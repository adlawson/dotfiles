# Shells. Not shell config/prompt setup (see nushell.nix for that pattern) -
# just the shell binaries themselves.
#
# If a package doesn't fit stdlib/langs/utils, create a new pkgs/<name>.nix
# file with the same shape as this one - it's auto-imported by home.nix, no
# extra wiring needed.
{ pkgs, ... }:

{
  home.packages = [
    pkgs.bash
    pkgs.fish
    pkgs.zsh
  ];
}
