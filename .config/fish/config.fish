/opt/homebrew/bin/brew shellenv | source

# Nix (home-manager) takes priority over Homebrew
fish_add_path --move --prepend --path $HOME/.nix-profile/bin /nix/var/nix/profiles/default/bin

set -gx LANG en_GB.UTF-8
set -gx VISUAL vim
set -gx EDITOR $VISUAL
set -gx CLAUDE_DISABLE_TIPS true
set -gx GOPATH $HOME/.go
set -gx JAVA_HOME /opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home

fish_add_path --path $HOME/.local/bin $GOPATH/bin
set -gx SWIFTLY_HOME_DIR $HOME/.swiftly
set -gx SWIFTLY_BIN_DIR $HOME/.swiftly/bin
set -gx SWIFTLY_TOOLCHAINS_DIR $HOME/Library/Developer/Toolchains
fish_add_path --path $SWIFTLY_BIN_DIR

if status is-interactive
    set -g fish_greeting
    command -sq direnv; and direnv hook fish | source

    if command -sq starship
        starship init fish | source
        function starship_transient_prompt_func
            starship module character
        end
        function starship_transient_rprompt_func
        end
        enable_transience
    end
end
