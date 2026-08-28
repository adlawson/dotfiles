# Programming language runtimes/toolchains and their package managers.
#
# If a package doesn't fit stdlib/langs/utils, create a new pkgs/<name>.nix
# file with the same shape as this one - it's auto-imported by home.nix, no
# extra wiring needed.
{ pkgs, ... }:

{
  home.packages = [
    pkgs.cargo
    pkgs.go
    pkgs.nodejs
    pkgs.python3
    pkgs.rustc
    pkgs.uv
  ];
}
