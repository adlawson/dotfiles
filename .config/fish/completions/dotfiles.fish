# Paths complete relative to $HOME, because `dotfiles` always runs git from $HOME.
function __dotfiles_paths
    set -l old $PWD
    builtin cd $HOME
    __fish_complete_path (commandline -ct)
    builtin cd $old
end

set -l git_cmds add status commit diff log push pull fetch checkout restore rm mv reset stash branch show config submodule
set -l path_cmds add rm mv restore checkout diff show reset

complete -c dotfiles -f
complete -c dotfiles -n __fish_use_subcommand -a install -d 'Install brew bundle, submodules and vim plugins'
complete -c dotfiles -n __fish_use_subcommand -a brew -d 'Run brew bundle on ~/.config/Brewfile'
complete -c dotfiles -n __fish_use_subcommand -a git -d 'Run git against the dotfiles repo'
complete -c dotfiles -n __fish_use_subcommand -a "$git_cmds"
complete -c dotfiles -n "__fish_seen_subcommand_from git; and not __fish_seen_subcommand_from $git_cmds" -a "$git_cmds"
complete -c dotfiles -n "__fish_seen_subcommand_from $path_cmds" -F -a '(__dotfiles_paths)'
