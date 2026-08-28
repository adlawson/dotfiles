# General-purpose CLI tools/utilities not tied to a specific language.
#
# If a package doesn't fit stdlib/langs/utils, create a new pkgs/<name>.nix
# file with the same shape as this one - it's auto-imported by home.nix, no
# extra wiring needed.
{ pkgs, ... }:

{
  home.packages = [
    pkgs.curl
    pkgs.fd
    pkgs.fzf
    pkgs.git
    pkgs.jq
    pkgs.neovim
    pkgs.ripgrep
    pkgs.vim
    pkgs.wget
  ];
}
