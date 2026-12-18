function dotfiles --description 'Manage the bare dotfiles repo (paths are relative to $HOME)'
    switch $argv[1]
        case install
            dotfiles brew
            dotfiles git config --local status.showUntrackedFiles no
            and dotfiles git submodule update --init
            and vim +PlugInstall +qall
        case brew
            brew bundle --file="$HOME/.config/Brewfile" $argv[2..]
        case git
            git -C "$HOME" --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" $argv[2..]
        case '*'
            git -C "$HOME" --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" $argv
    end
end
