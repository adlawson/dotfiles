function dotfiles --description 'Manage the bare dotfiles repo (paths are relative to $HOME)'
    switch $argv[1]
        case install
            dotfiles brew

            # Make fish the login shell (needs sudo). Skipped when already set.
            set -l fish_path /opt/homebrew/bin/fish
            if test -x $fish_path
                grep -qx $fish_path /etc/shells; or echo $fish_path | sudo tee -a /etc/shells >/dev/null
                test (dscl . -read /Users/$USER UserShell | string replace 'UserShell: ' '') = $fish_path; or chsh -s $fish_path
            end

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
